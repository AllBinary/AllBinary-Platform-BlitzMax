' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses TransformInfoInterface WeblisketSessionInterface PageContext HashMap

Interface TransformInfoHttpInterface Extends TransformInfoInterface
    Method getWeblisketSession:WeblisketSessionInterface()
    Method getPageContext:PageContext()
    Method getPropertiesHashMap:HashMap()
End Interface

Type TransformInfoHttpInterface_S
    Global jinst:TransformInfoHttpInterface_S

    Function jc:TransformInfoHttpInterface_S()
        If jinst = Null Then
            jinst = New TransformInfoHttpInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

