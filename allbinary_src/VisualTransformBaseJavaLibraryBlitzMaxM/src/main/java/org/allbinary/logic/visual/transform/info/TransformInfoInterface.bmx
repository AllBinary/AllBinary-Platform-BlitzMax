' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses TableMappingInterface HashMap Exception AbPath Document TransformInfoObjectConfigInterface

Interface TransformInfoInterface Extends TableMappingInterface
    Method log:String()
    Method override_(hashMap_l:HashMap)
    Method getName:String()
    Method setStoreName(value:String)
    Method getStoreName:String()
    Method getObjectFile:String()
    Method getObject:Object()
    Method getTemplateFilePath:AbPath()
    Method getTemplateFile:String()
    Method getTemplate:String()
    Method getDataFilePath:AbPath()
    Method getDataFile:String()
    Method getDataDocument:Document()
    Method setName(value:String)
    Method setObjectFile(value:String)
    Method setObject(anyType:Object)
    Method setObjectConfigInterface(transformInfoObjectConfigInterface_l:TransformInfoObjectConfigInterface)
    Method getObjectConfigInterface:TransformInfoObjectConfigInterface()
    Method setTemplateFile(value:String)
    Method setTemplate(value:String)
    Method setDataFile(value:String)
    Method setData(value:String)
    Method setChild()
    Method isChild:Int()
End Interface

Type TransformInfoInterface_S
    Global jinst:TransformInfoInterface_S

    Function jc:TransformInfoInterface_S()
        If jinst = Null Then
            jinst = New TransformInfoInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

