' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses TransformInfoHttpInterface

Interface TransformInfoHttpStoreInterface Extends TransformInfoHttpInterface
    Method setStoreName(value:String)
    Method getStoreName:String()
End Interface

Type TransformInfoHttpStoreInterface_S
    Global jinst:TransformInfoHttpStoreInterface_S

    Function jc:TransformInfoHttpStoreInterface_S()
        If jinst = Null Then
            jinst = New TransformInfoHttpStoreInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

