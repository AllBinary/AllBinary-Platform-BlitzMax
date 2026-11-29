' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses AbContext TransformInfoHttpInterface StoreFrontInterface HashMap PageContext TransformInfoObjectConfigInterface AbPath Exception Document BasicArrayList WeblisketSessionInterface

Type TransformInfoBasic Extends AbContext Implements TransformInfoHttpInterface
    Field storeFrontInterface_TransformInfoBasic_t:StoreFrontInterface
    

    Method jinit_TransformInfoBasic:TransformInfoBasic(storeFrontInterface_l:StoreFrontInterface, propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_AbContext(propertiesHashMap, pageContext_l)
        Self.storeFrontInterface_TransformInfoBasic_t = storeFrontInterface_l
        Return Self
    End Method
    

    Method getStoreName:String()
        Return Self.storeFrontInterface_TransformInfoBasic_t.getName()
    End Method
    

    Method log:String()
        Return Self.commonStrings_t.NOT_IMPLEMENTED
    End Method
    

    Method override_(hashMap_l:HashMap)
    End Method
    

    Method getName:String()
        Return ""
    End Method
    

    Method getObjectFile:String()
        Return ""
    End Method
    

    Method getObject:Object()
        Return Null
    End Method
    

    Method getObjectConfigInterface:TransformInfoObjectConfigInterface()
        Return Null
    End Method
    

    Method setObjectConfigInterface(transformInfoObjectConfigInterface_l:TransformInfoObjectConfigInterface)
    End Method
    

    Method getTemplateFilePath:AbPath()
        Return Null
    End Method
    

    Method getTemplateFile:String()
        Return ""
    End Method
    

    Method getTemplate:String()
        Return ""
    End Method
    

    Method getDataFilePath:AbPath()
        Return Null
    End Method
    

    Method getDataFile:String()
        Return ""
    End Method
    

    Method getDataDocument:Document()
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method setName(value:String)
    End Method
    

    Method setStoreName(value:String)
    End Method
    

    Method setObjectFile(value:String)
    End Method
    

    Method setObject(anyType:Object)
    End Method
    

    Method setObjectConfigFile(value:String)
    End Method
    

    Method setTemplateFile(value:String)
    End Method
    

    Method setTemplate(value:String)
    End Method
    

    Method setDataFile(value:String)
    End Method
    

    Method setData(value:String)
    End Method
    

    Method setChild()
    End Method
    

    Method isChild:Int()
        Return True
    End Method
    

    Method getImportUriPath:String()
        Return ""
    End Method
    

    Method setImportUriPath(importUriPath:String)
    End Method
    

    Method getKey:Object()
        Return Null
    End Method
    

    Method toVector:BasicArrayList()
        Return Null
    End Method
    

    Method toHashMap:HashMap()
        Return Null
    End Method
    

    Method getWeblisketSession:WeblisketSessionInterface()
        Return Super.getWeblisketSession()
    End Method
    

    Method getPageContext:PageContext()
        Return Super.getPageContext()
    End Method
    

    Method getPropertiesHashMap:HashMap()
        Return Super.getPropertiesHashMap()
    End Method
End Type

Type TransformInfoBasic_S
    Global jinst:TransformInfoBasic_S

    Function jc:TransformInfoBasic_S()
        If jinst = Null Then
            jinst = New TransformInfoBasic_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

