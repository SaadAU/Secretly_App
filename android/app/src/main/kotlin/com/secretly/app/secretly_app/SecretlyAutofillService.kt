package com.secretly.app.secretly_app

import android.app.PendingIntent
import android.app.assist.AssistStructure
import android.content.Intent
import android.os.Build
import android.service.autofill.AutofillService
import android.service.autofill.Dataset
import android.service.autofill.FillCallback
import android.service.autofill.FillContext
import android.service.autofill.FillRequest
import android.service.autofill.FillResponse
import android.service.autofill.SaveCallback
import android.service.autofill.SaveRequest
import android.util.Log
import android.view.View
import android.view.autofill.AutofillId
import android.widget.RemoteViews

class SecretlyAutofillService : AutofillService() {
    override fun onFillRequest(
        request: FillRequest,
        cancellationSignal: android.os.CancellationSignal,
        callback: FillCallback
    ) {
        try {
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
                callback.onSuccess(null)
                return
            }

            val contexts: List<FillContext> = request.fillContexts
            if (contexts.isEmpty()) {
                callback.onSuccess(null)
                return
            }

            val latestContext = contexts.last()
            val structure = latestContext.structure
            val usernameId = findFieldId(structure, listOf("user", "email", "login", "identifier"))
            val passwordId = findFieldId(structure, listOf("pass", "password"))

            if (usernameId == null && passwordId == null) {
                callback.onSuccess(null)
                return
            }

            val presentation = RemoteViews(packageName, android.R.layout.simple_list_item_1)
            presentation.setTextViewText(android.R.id.text1, "Unlock Secretly to fill")

            val intent = Intent(this, MainActivity::class.java)
            intent.flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
            intent.putExtra("autofill_request", true)
            val pendingIntent = PendingIntent.getActivity(
                this,
                1001,
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_MUTABLE
            )

            val datasetBuilder = Dataset.Builder(presentation)
            if (usernameId != null) {
                datasetBuilder.setValue(usernameId, null)
            }
            if (passwordId != null) {
                datasetBuilder.setValue(passwordId, null)
            }
            datasetBuilder.setAuthentication(pendingIntent.intentSender)

            val response = FillResponse.Builder()
                .addDataset(datasetBuilder.build())
                .build()
            callback.onSuccess(response)
        } catch (e: Exception) {
            Log.e("SecretlyAutofill", "Fill request failed", e)
            callback.onFailure("Unable to process autofill request")
        }
    }

    override fun onSaveRequest(request: SaveRequest, callback: SaveCallback) {
        callback.onSuccess()
    }

    private fun findFieldId(structure: AssistStructure, hints: List<String>): AutofillId? {
        for (i in 0 until structure.windowNodeCount) {
            val node = structure.getWindowNodeAt(i).rootViewNode
            val found = findNodeRecursive(node, hints)
            if (found != null) {
                return found.autofillId
            }
        }
        return null
    }

    private fun findNodeRecursive(node: AssistStructure.ViewNode, hints: List<String>): AssistStructure.ViewNode? {
        val idEntry = node.idEntry ?: ""
        val hintText = node.hint?.toString() ?: ""
        val autofillHints = node.autofillHints?.joinToString(" ") ?: ""
        val text = (idEntry + " " + hintText + " " + autofillHints).lowercase()

        if (hints.any { text.contains(it) }) {
            return node
        }

        for (i in 0 until node.childCount) {
            val child = node.getChildAt(i)
            val found = findNodeRecursive(child, hints)
            if (found != null) {
                return found
            }
        }
        return null
    }
}
