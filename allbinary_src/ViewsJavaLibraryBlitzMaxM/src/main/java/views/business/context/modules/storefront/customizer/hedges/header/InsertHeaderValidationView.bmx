' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.hedges.header
' juses TopBarView ValidationComponentInterface LogUtil MultipartRequestParams HashMap StoreFrontFactory StoreFrontInterface URLGLOBALS LogoData HeadingValidation TransformInfoInterface Exception Document LogConfigTypes LogConfigTypeFactory JBoolean CustomizerUtil DomNodeInterface StringMaker Node

Type InsertHeaderValidationView Extends TopBarView Implements ValidationComponentInterface
    ' logUtil is the field of TopBarView
    Field LOGOPATH_InsertHeaderValidationView:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InsertHeaderValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.LOGOPATH_InsertHeaderValidationView = "logo/"
    End Method
    

    Method jinit_InsertHeaderValidationView:InsertHeaderValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_TopBarView(transformInfoInterface_l)
        Self.jfields_InsertHeaderValidationView()
        Local multipartRequestHashMap:HashMap = New MultipartRequestParams.jinit_MultipartRequestParams(Self.getPageContext()).toHashMap()
        Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(Self.getWeblisketSession().getStoreName())
        Local fullPath:String = (URLGLOBALS_S.getWebappPath() + storeFrontInterface_l.getCurrentHostNamePath()) + Self.LOGOPATH_InsertHeaderValidationView
        multipartRequestHashMap.put(LogoData_S.getInstance().IMAGEPATH, fullPath)
        Self.heading = New HeadingValidation.jinit_HeadingValidation(multipartRequestHashMap)
        Return Self
    End Method
    

    Method toXmlDoc:Document()
        Return Null
    End Method
    

    Method isValid:JBoolean()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("topbarValidation", Self, Self.commonStrings_t.IS_VALID)
            End If
            Local isValid:JBoolean = Self.heading.isValid()
            If isValid = JBoolean_S.jc().TRUE_ Then
                CustomizerUtil_S.getInstance().insert(Self.getTransformInfoInterface(), DomNodeInterface(Self))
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
            stringBuffer.append(Self.heading.validationInfo())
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
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type InsertHeaderValidationView_S
    Global jinst:InsertHeaderValidationView_S

    Function jc:InsertHeaderValidationView_S()
        If jinst = Null Then
            jinst = New InsertHeaderValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

