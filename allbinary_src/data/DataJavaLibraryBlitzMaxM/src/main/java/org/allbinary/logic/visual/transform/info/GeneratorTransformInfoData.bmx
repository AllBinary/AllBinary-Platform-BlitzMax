' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses

Type GeneratorTransformInfoData Extends JObject
    

    Method jinit_GeneratorTransformInfoData:GeneratorTransformInfoData()
        Return Self
    End Method
End Type

Type GeneratorTransformInfoData_S
    Global jinst:GeneratorTransformInfoData_S
    Field NAME:String

    Function jc:GeneratorTransformInfoData_S()
        If jinst = Null Then
            jinst = New GeneratorTransformInfoData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "GENERATOR_TRANSFORM_INFO_NAME"
    End Method
End Type

