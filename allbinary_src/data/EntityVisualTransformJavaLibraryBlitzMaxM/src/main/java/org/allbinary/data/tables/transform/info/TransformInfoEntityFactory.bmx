' Generated Code Do Not Modify
' package org.allbinary.data.tables.transform.info
' juses LogUtil TransformInfoEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception TransformInfoObjectConfigGeneratorFactoryInterface TransformInfoObjectConfigAndManipulatorFactoryBase TransformInfoFactoryInterface

Type TransformInfoEntityFactory Extends JObject
    

    Method jinit_TransformInfoEntityFactory:TransformInfoEntityFactory()
        Return Self
    End Method
End Type

Type TransformInfoEntityFactory_S
    Global jinst:TransformInfoEntityFactory_S

    Function jc:TransformInfoEntityFactory_S()
        If jinst = Null Then
            jinst = New TransformInfoEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:TransformInfoEntity(transformInfoObjectConfigGeneratorFactoryInterface_l:TransformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface:TransformInfoObjectConfigAndManipulatorFactoryBase, transformInfoFactoryInterface_l:TransformInfoFactoryInterface)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Return New TransformInfoEntity.jinit_TransformInfoEntity(transformInfoObjectConfigGeneratorFactoryInterface_l, transformInfoObjectConfigAndManipulatorFactoryInterface, transformInfoFactoryInterface_l)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                logUtil_l.put(commonStrings_l.EXCEPTION, "TransformInfoEntityFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

