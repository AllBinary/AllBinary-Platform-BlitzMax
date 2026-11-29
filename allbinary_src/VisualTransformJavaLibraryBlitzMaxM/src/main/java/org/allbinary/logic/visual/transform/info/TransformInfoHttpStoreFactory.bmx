' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses TransformInfoFactoryInterface TransformInfoHttpStore TransformInfoInterface HashMap PageContext Exception

Type TransformInfoHttpStoreFactory Extends JObject Implements TransformInfoFactoryInterface
    

    Method jinit_TransformInfoHttpStoreFactory:TransformInfoHttpStoreFactory()
        Return Self
    End Method
    

    Method getInstance:TransformInfoInterface(databaseHashMap:HashMap, propertiesHashMap:HashMap, pageContext_l:PageContext)
        Return New TransformInfoHttpStore.jinit_TransformInfoHttpStore(databaseHashMap, propertiesHashMap, pageContext_l)
    End Method
End Type

Type TransformInfoHttpStoreFactory_S
    Global jinst:TransformInfoHttpStoreFactory_S
    Field instance:TransformInfoHttpStoreFactory

    Function jc:TransformInfoHttpStoreFactory_S()
        If jinst = Null Then
            jinst = New TransformInfoHttpStoreFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformInfoHttpStoreFactory.jinit_TransformInfoHttpStoreFactory()
    End Method
    

    Function getInstance:TransformInfoHttpStoreFactory()
        Return TransformInfoHttpStoreFactory_S.jc().instance
    End Function
End Type

