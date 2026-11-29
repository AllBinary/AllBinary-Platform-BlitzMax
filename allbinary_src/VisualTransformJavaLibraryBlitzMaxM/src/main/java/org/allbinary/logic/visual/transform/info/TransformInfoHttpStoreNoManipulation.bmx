' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses TransformInfoHttpStore HashMap PageContext Exception TransformInfoObjectConfigNoManipulationFactory

Type TransformInfoHttpStoreNoManipulation Extends TransformInfoHttpStore
    

    Method jinit_TransformInfoHttpStoreNoManipulation:TransformInfoHttpStoreNoManipulation(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_TransformInfoHttpStore(propertiesHashMap, pageContext_l)
        Return Self
    End Method
    

    Method setObjectConfigFile(value:String)
        Self.setObjectConfigFileName(value)
        Self.setObjectConfigInterface(TransformInfoObjectConfigNoManipulationFactory_S.getInstance().getInstance(Self, Self.getObjectConfigFilePath()))
    End Method
    

    Method setObjectConfig(value:String)
        Throw New Exception.jinit_Exception("Should not set from config")
    End Method
End Type

Type TransformInfoHttpStoreNoManipulation_S
    Global jinst:TransformInfoHttpStoreNoManipulation_S

    Function jc:TransformInfoHttpStoreNoManipulation_S()
        If jinst = Null Then
            jinst = New TransformInfoHttpStoreNoManipulation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

