' Generated Code Do Not Modify
' package org.allbinary.android.activity
' juses View Runnable

Interface ViewCompositeInterface
    Method getRootView:View()
    Method getView:View()
    Method runOnUiThread(action:Runnable)
End Interface

Type ViewCompositeInterface_S
    Global jinst:ViewCompositeInterface_S

    Function jc:ViewCompositeInterface_S()
        If jinst = Null Then
            jinst = New ViewCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

