' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses

Type CustomizerTransformInfoData Extends JObject
    

    Method jinit_CustomizerTransformInfoData:CustomizerTransformInfoData()
        Return Self
    End Method
End Type

Type CustomizerTransformInfoData_S
    Global jinst:CustomizerTransformInfoData_S
    Field NAME:String

    Function jc:CustomizerTransformInfoData_S()
        If jinst = Null Then
            jinst = New CustomizerTransformInfoData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "CUSTOMIZER_TRANSFORM_INFO_NAME"
    End Method
End Type

