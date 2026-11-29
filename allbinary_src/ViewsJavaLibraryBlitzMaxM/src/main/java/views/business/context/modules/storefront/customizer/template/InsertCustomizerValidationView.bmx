' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.template
' juses HttpStoreComponentView ValidationComponentInterface LogUtil LogConfigTypes LogConfigTypeFactory RequestParams HashMap TransformInfoData TransformInfoInterface Exception JBoolean StringValidationUtil NoTemplateTransformInfoObjectConfig BasicArrayList StringMaker TransformInfo TransformFactory TransformInterface InsertTemplateCustomizerTransformInfoObjectConfig CommonSeps TransformInfosData GeneratorTransformInfoData TransformInfoEntityBuilder Document Node ValidationOnlyTempUtil

Type InsertCustomizerValidationView Extends HttpStoreComponentView Implements ValidationComponentInterface
    ' logUtil is the field of HttpStoreComponentView
    Field viewName_InsertCustomizerValidationView:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InsertCustomizerValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InsertCustomizerValidationView:InsertCustomizerValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_InsertCustomizerValidationView()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + transformInfoInterface_l.getName(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Local requestHashMap:HashMap = New RequestParams.jinit_RequestParams(Self.getPageContext()).toHashMap()
        Self.viewName_InsertCustomizerValidationView = String(requestHashMap.get(TransformInfoData_S.getInstance().NAME))
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Started Validation", Self, Self.commonStrings_t.IS_VALID)
            End If
            Local isValid:JBoolean = JBoolean_S.jc().TRUE_
            If StringValidationUtil_S.getInstance().isEmpty(Self.viewName_InsertCustomizerValidationView) Then
                isValid = JBoolean_S.jc().FALSE_
            Else
                Local objectConfig:NoTemplateTransformInfoObjectConfig = New NoTemplateTransformInfoObjectConfig.jinit_NoTemplateTransformInfoObjectConfig(Self.getTransformInfoInterface(), Self.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc())
                Local componentVector:BasicArrayList = objectConfig.getGroupTransforms()
                Local size:Int = componentVector.size()
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append("Pointing ")
                    stringBuffer.appendint(componentVector.size())
                    stringBuffer.append(" Components")
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.IS_VALID)
                End If
                If 1 Then
                    Local index:Int = 0
                    #jl1
                    While index < size
                    Local transformInfo_l:TransformInfo = TransformInfo(componentVector.get(index))
                    Local transformInfoName:String = transformInfo_l.getName()
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                        Self.logUtil_t.putF("Setting Template Component with ViewName: " + transformInfoName, Self, Self.commonStrings_t.IS_VALID)
                    End If
                    Local componentInterface:TransformInterface = TransformFactory_S.getInstance().getInstance(Self.abeClientInformation, transformInfoName, Self.getTransformInfoInterface())
                    Local templateViewObjectConfig:InsertTemplateCustomizerTransformInfoObjectConfig = New InsertTemplateCustomizerTransformInfoObjectConfig.jinit_InsertTemplateCustomizerTransformInfoObjectConfig(componentInterface.getTransformInfoInterface(), componentInterface.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc())
                    Local storeName:String = Self.getTransformInfoInterface().getStoreName()
                    Local endIndex:Int = JR.indexOf(Self.viewName_InsertCustomizerValidationView, storeName) + (storeName).Length
                    Local storePrepend:String = (Self.viewName_InsertCustomizerValidationView)[0..endIndex]
                    Local viewNamePostfix:String = (Self.viewName_InsertCustomizerValidationView)[endIndex..(Self.viewName_InsertCustomizerValidationView).Length]
                    Local newViewNameStringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    newViewNameStringBuffer.append(storePrepend)
                    Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
                    Local transformInfosData_l:TransformInfosData = TransformInfosData_S.getInstance()
                    If JR.indexOf(transformInfoName, transformInfosData_l.SMALL_PREVIEW) >= 0 Then
                        newViewNameStringBuffer.append(commonSeps_l.SPACE)
                        newViewNameStringBuffer.append(transformInfosData_l.SMALL_PREVIEW)
                    ElseIf JR.indexOf(transformInfoName, transformInfosData_l.PREVIEW) >= 0 Then
                        newViewNameStringBuffer.append(commonSeps_l.SPACE)
                        newViewNameStringBuffer.append(transformInfosData_l.PREVIEW)
                    End If
                    newViewNameStringBuffer.append(commonSeps_l.SPACE)
                    newViewNameStringBuffer.append(viewNamePostfix)
                    If JR.indexOf(transformInfoName, GeneratorTransformInfoData_S.jc().NAME) >= 0 Then
                        newViewNameStringBuffer.append(commonSeps_l.SPACE)
                        newViewNameStringBuffer.append(GeneratorTransformInfoData_S.jc().NAME)
                    End If
                    Local newViewName:String = newViewNameStringBuffer.toString()
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                        stringBuffer.append("Template Component: ")
                        stringBuffer.append(transformInfoName)
                        stringBuffer.append("~n Now Pointing To View Name: ")
                        stringBuffer.append(newViewName)
                        Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.IS_VALID)
                    End If
                    templateViewObjectConfig.set(newViewName)
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                        stringBuffer.append("Template Component: ")
                        stringBuffer.append(transformInfoName)
                        stringBuffer.append("~n with ObjectConfig: ")
                        stringBuffer.append(templateViewObjectConfig.toString())
                        Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.IS_VALID)
                    End If
                    componentInterface.getTransformInfoInterface().setObjectConfigInterface(templateViewObjectConfig)
                    Local updatedTransformInfoHashMap:HashMap = componentInterface.getTransformInfoInterface().toHashMap()
                    TransformInfoEntityBuilder_S.getInstance().update(updatedTransformInfoHashMap)
                        index :+ 1
                    Wend
                End If
            End If
            Return isValid
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to validate", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Error: Template Name Is Empty.")
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Getting Validation Info"
        End Try
        Return ""
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method view:String()
        Return ValidationOnlyTempUtil_S.getInstance().view(Self)
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type InsertCustomizerValidationView_S
    Global jinst:InsertCustomizerValidationView_S

    Function jc:InsertCustomizerValidationView_S()
        If jinst = Null Then
            jinst = New InsertCustomizerValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

