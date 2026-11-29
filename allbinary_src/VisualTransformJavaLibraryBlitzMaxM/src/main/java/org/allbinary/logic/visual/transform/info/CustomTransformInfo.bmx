' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses TransformInfo TransformInfoInterface Exception

Type CustomTransformInfo Extends TransformInfo
    

    Method jinit_CustomTransformInfo:CustomTransformInfo(outputTypeName:String, inputOutputTypeName:String, inputOutputTypeFile:String, name:String, objectFileName:String, objectConfigFileName:String, templateFileName:String, dataFileName:String)
        Self.jinit_TransformInfo()
        Return Self
    End Method
End Type

Type CustomTransformInfo_S
    Global jinst:CustomTransformInfo_S

    Function jc:CustomTransformInfo_S()
        If jinst = Null Then
            jinst = New CustomTransformInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

