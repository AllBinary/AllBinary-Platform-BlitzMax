' Generated Code Do Not Modify
' package org.allbinary.android.view
' juses Runnable

Type AllBinaryRenderer Extends JObject

    Method jinit_AllBinaryRenderer:AllBinaryRenderer()
        Return Self
    End Method
    

    Method setRunnable(runnable_l:Runnable)
    End Method
    

    Method clearRunnable()
    End Method
End Type

Type AllBinaryRenderer_S
    Global jinst:AllBinaryRenderer_S
    Field instance:AllBinaryRenderer

    Function jc:AllBinaryRenderer_S()
        If jinst = Null Then
            jinst = New AllBinaryRenderer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AllBinaryRenderer.jinit_AllBinaryRenderer()
    End Method
    

    Function getInstance:AllBinaryRenderer()
        Return AllBinaryRenderer_S.jc().instance
    End Function
End Type

