' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses

Type RootTransformInfoData Extends JObject
    

    Method jinit_RootTransformInfoData:RootTransformInfoData()
        Return Self
    End Method
End Type

Type RootTransformInfoData_S
    Global jinst:RootTransformInfoData_S
    Field NAME:String

    Function jc:RootTransformInfoData_S()
        If jinst = Null Then
            jinst = New RootTransformInfoData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "ROOT_TRANSFORM_INFO_NAME"
    End Method
End Type

