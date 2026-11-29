' Generated Code Do Not Modify
' package org.allbinary.thread
' juses Runnable

Type ARunnable Extends JObject Implements Runnable

    Method jinit_ARunnable:ARunnable()
        Return Self
    End Method
    

    Method run()
    End Method
End Type

Type ARunnable_S
    Global jinst:ARunnable_S

    Function jc:ARunnable_S()
        If jinst = Null Then
            jinst = New ARunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

