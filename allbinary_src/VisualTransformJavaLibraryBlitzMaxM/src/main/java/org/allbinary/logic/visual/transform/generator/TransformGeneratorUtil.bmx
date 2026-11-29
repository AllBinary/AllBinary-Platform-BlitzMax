' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.generator
' juses LogUtil LogConfigTypes LogConfigTypeFactory TransformFactory TransformInterface TransformInfoHttpInterface InputOutputTypeData StoreFileGenerator Exception AbeClientInformationInterface TransformInfoInterface TransformInfoDomNode

Type TransformGeneratorUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformGeneratorUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformGeneratorUtil:TransformGeneratorUtil()
        Self.jfields_TransformGeneratorUtil()
        Return Self
    End Method
    

    Method generate(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface, ownerTransformInfoInterface:TransformInfoInterface)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Generating View: " + transformInfoInterface_l.getName(), Self, "generate()")
            End If
            Local componentInterface:TransformInterface = TransformFactory_S.getInstance().getInstance(abeClientInformation, transformInfoInterface_l.getName(), ownerTransformInfoInterface)
            Local result:String = componentInterface.view()
            Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(componentInterface.getTransformInfoInterface())
            Local inputOutputTypeData_l:InputOutputTypeData = InputOutputTypeData_S.getInstance()
            If JR.indexOf(result, "<HTML>") >= 0 Then
                httpTransformInfoInterface.getPropertiesHashMap().put(inputOutputTypeData_l.NAME, inputOutputTypeData_l.DEFAULT_)
            Else
                httpTransformInfoInterface.getPropertiesHashMap().put(inputOutputTypeData_l.NAME, inputOutputTypeData_l.DEFAULT_FRAGMENT)
            End If
            New StoreFileGenerator.jinit_StoreFileGenerator(componentInterface.getTransformInfoInterface()).process(result)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put("Failed to generate a view", Self, "generate()", e)
            End If
            Throw e
        End Try
    End Method
    

    Method generate(abeClientInformation:AbeClientInformationInterface, transformInfoDomNode_l:TransformInfoDomNode, ownerTransformInfoInterface:TransformInfoInterface)
        Self.generate(abeClientInformation, transformInfoDomNode_l.getTransformInfoInterface(), ownerTransformInfoInterface)
    End Method
End Type

Type TransformGeneratorUtil_S
    Global jinst:TransformGeneratorUtil_S
    Field instance:TransformGeneratorUtil

    Function jc:TransformGeneratorUtil_S()
        If jinst = Null Then
            jinst = New TransformGeneratorUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformGeneratorUtil.jinit_TransformGeneratorUtil()
    End Method
    

    Function getInstance:TransformGeneratorUtil()
        Return TransformGeneratorUtil_S.jc().instance
    End Function
End Type

