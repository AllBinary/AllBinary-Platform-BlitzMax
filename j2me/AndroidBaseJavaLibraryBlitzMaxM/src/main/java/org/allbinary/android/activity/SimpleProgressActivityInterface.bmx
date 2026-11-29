' Generated Code Do Not Modify
' package org.allbinary.android.activity
' juses Runnable Exception

Interface SimpleProgressActivityInterface
    Method runOnUiThread(action:Runnable)
    Method onSetProgress(value:Int, text:String)
    Method onDismissProgress(animationSequence:Int[])
    Method onShowProgress(indeterminate:Int, animationSequence:Int[])
End Interface

Type SimpleProgressActivityInterface_S
    Global jinst:SimpleProgressActivityInterface_S

    Function jc:SimpleProgressActivityInterface_S()
        If jinst = Null Then
            jinst = New SimpleProgressActivityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

