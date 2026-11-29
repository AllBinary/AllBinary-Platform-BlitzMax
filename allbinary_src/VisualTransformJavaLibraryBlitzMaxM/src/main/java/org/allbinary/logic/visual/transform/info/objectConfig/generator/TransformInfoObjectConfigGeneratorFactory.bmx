' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.objectConfig.generator
' juses TransformInfoObjectConfigGeneratorFactoryInterface LogUtil LogConfigTypes LogConfigTypeFactory CommonStrings InputOutputTypeData Exception StoreFileGenerator BasicGenerator TransformInfoObjectConfigGenerator TransformInfoInterface

Type TransformInfoObjectConfigGeneratorFactory Extends JObject Implements TransformInfoObjectConfigGeneratorFactoryInterface
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoObjectConfigGeneratorFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformInfoObjectConfigGeneratorFactory:TransformInfoObjectConfigGeneratorFactory()
        Self.jfields_TransformInfoObjectConfigGeneratorFactory()
        Return Self
    End Method
    

    Method getInstance:TransformInfoObjectConfigGenerator(transformInfoInterface_l:TransformInfoInterface)
        Local type_:String = String(transformInfoInterface_l.getObjectConfigInterface().getOutputTypeName())
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF("Generating Instance for type: " + type_, Self, commonStrings_l.GET_INSTANCE)
        End If
        If ((type_ = Null) Or ((type_).Compare(InputOutputTypeData_S.getInstance().RESPONSE) = 0)) Or transformInfoInterface_l.isChild() Then
            Return New BasicGenerator.jinit_BasicGenerator()
        ElseIf (type_).Compare(InputOutputTypeData_S.getInstance().FILE) = 0 Then
            Return New StoreFileGenerator.jinit_StoreFileGenerator(transformInfoInterface_l)
        Else
            Throw New Exception.jinit_Exception("No Such TransformInfoObjectConfigGenerator Type")
        End If
        Return Null
    End Method
End Type

Type TransformInfoObjectConfigGeneratorFactory_S
    Global jinst:TransformInfoObjectConfigGeneratorFactory_S
    Field instance:TransformInfoObjectConfigGeneratorFactory

    Function jc:TransformInfoObjectConfigGeneratorFactory_S()
        If jinst = Null Then
            jinst = New TransformInfoObjectConfigGeneratorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformInfoObjectConfigGeneratorFactory.jinit_TransformInfoObjectConfigGeneratorFactory()
    End Method
    

    Function getInstance:TransformInfoObjectConfigGeneratorFactory()
        Return TransformInfoObjectConfigGeneratorFactory_S.jc().instance
    End Function
End Type

