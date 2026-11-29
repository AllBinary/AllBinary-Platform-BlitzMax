' Generated Code Do Not Modify
' package org.allbinary.data.tables.transform.info
' juses TransformInfoEntityFactory TransformInfoObjectConfigGeneratorFactory TransformInfoObjectConfigAndManipulatorFactory TransformInfoHttpStoreFactory TransformInfoEntity

Type TransformInfoEntityBuilder Extends JObject

    Method jinit_TransformInfoEntityBuilder:TransformInfoEntityBuilder()
        Return Self
    End Method
End Type

Type TransformInfoEntityBuilder_S
    Global jinst:TransformInfoEntityBuilder_S

    Function jc:TransformInfoEntityBuilder_S()
        If jinst = Null Then
            jinst = New TransformInfoEntityBuilder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:TransformInfoEntity()
        Return TransformInfoEntityFactory_S.getInstance(TransformInfoObjectConfigGeneratorFactory_S.getInstance(), TransformInfoObjectConfigAndManipulatorFactory_S.getInstance(), TransformInfoHttpStoreFactory_S.getInstance())
    End Function
End Type

