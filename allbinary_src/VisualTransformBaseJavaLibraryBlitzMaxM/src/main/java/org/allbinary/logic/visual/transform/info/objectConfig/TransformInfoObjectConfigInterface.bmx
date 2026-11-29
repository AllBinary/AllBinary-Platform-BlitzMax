' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.objectConfig
' juses DomDocumentMappingInterface TransformInfoInterface Exception BasicArrayList

Interface TransformInfoObjectConfigInterface Extends DomDocumentMappingInterface
    Method containsView:Int(transformInfoInterface_l:TransformInfoInterface)
    Method getName:String()
    Method getTransformsGroup:BasicArrayList(group:String)
    Method getTransforms:BasicArrayList()
    Method getParentTransforms:BasicArrayList()
    Method getGroupTransforms:BasicArrayList()
    Method getOutputTypeName:String()
    Method setOutputTypeName(value:String)
    Method getInputOutputTypeName:String()
    Method getInputOutputTypeFile:String()
    Method getImportUriPath:String()
End Interface

Type TransformInfoObjectConfigInterface_S
    Global jinst:TransformInfoObjectConfigInterface_S

    Function jc:TransformInfoObjectConfigInterface_S()
        If jinst = Null Then
            jinst = New TransformInfoObjectConfigInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

