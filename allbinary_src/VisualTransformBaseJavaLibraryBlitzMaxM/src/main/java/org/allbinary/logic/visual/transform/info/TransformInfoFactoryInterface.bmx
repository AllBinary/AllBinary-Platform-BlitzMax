' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses TransformInfoInterface HashMap PageContext Exception

Interface TransformInfoFactoryInterface
    Method getInstance:TransformInfoInterface(databaseHashMap:HashMap, propertiesHashMap:HashMap, pageContext_l:PageContext)
End Interface

Type TransformInfoFactoryInterface_S
    Global jinst:TransformInfoFactoryInterface_S

    Function jc:TransformInfoFactoryInterface_S()
        If jinst = Null Then
            jinst = New TransformInfoFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

