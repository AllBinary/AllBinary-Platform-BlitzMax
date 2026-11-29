' Generated Code Do Not Modify
' package org.allbinary.android.activity
' juses Runnable

Interface ProgressActivityInterface
    Method runOnUiThread(action:Runnable)
    Method onDismissTitleProgressBar()
    Method onShowTitleProgressBar(value:Int, indeterminate:Int)
    Method onTitleProgressBarSetProgress(value:Int)
End Interface

Type ProgressActivityInterface_S
    Global jinst:ProgressActivityInterface_S

    Function jc:ProgressActivityInterface_S()
        If jinst = Null Then
            jinst = New ProgressActivityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

