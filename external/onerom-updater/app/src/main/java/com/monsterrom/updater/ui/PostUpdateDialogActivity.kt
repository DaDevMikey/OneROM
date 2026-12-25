package com.monsterrom.updater.ui

import android.app.Activity
import android.app.AlertDialog
import android.content.Intent
import android.os.Bundle
import com.monsterrom.updater.utils.SystemUtils

class PostUpdateDialogActivity : Activity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        val version = intent.getStringExtra(EXTRA_VERSION)
            ?.takeIf { it.isNotBlank() }
            ?: SystemUtils.getShortVersion()

        AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
            .setTitle("Update complete")
            .setMessage("OneROM Zeta 9.5 ($version) has been updated successfully.")
            .setPositiveButton("View changelog") { _, _ ->
                startActivity(
                    Intent(this, LastUpdateActivity::class.java).apply {
                        addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP or Intent.FLAG_ACTIVITY_SINGLE_TOP)
                    }
                )
                finish()
            }
            .setNegativeButton("Done") { _, _ ->
                finish()
            }
            .setOnCancelListener {
                finish()
            }
            .show()
    }

    companion object {
        const val EXTRA_VERSION = "extra_post_update_version"
    }
}
