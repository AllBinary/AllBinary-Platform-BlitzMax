' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses TransformInfoInterface

Type TransformInfoFactory Extends JObject
    

    Method jinit_TransformInfoFactory:TransformInfoFactory()
        Return Self
    End Method
    

    Method getInstance:TransformInfoInterface()
        Return Null
    End Method
End Type

Type TransformInfoFactory_S
    Global jinst:TransformInfoFactory_S

    Function jc:TransformInfoFactory_S()
        If jinst = Null Then
            jinst = New TransformInfoFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

