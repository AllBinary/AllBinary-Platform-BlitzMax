' Generated Code Do Not Modify
' package views.admin.storefront
' juses HttpContextView ValidationComponentInterface LogUtil StoreFrontInterface StoreFront HttpServletRequest TransformInfoInterface Exception JBoolean StoreFrontFactory AbFile AbPath StringUtil LogConfigTypes LogConfigTypeFactory StringMaker URLGLOBALS FREEBLISKET_PATH_GLOBALS Document Node ValidationOnlyTempUtil

Type AddValidationStoreFrontView Extends HttpContextView Implements ValidationComponentInterface
    ' logUtil is the field of HttpContextView
    Field newStoreFrontInterface:StoreFrontInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AddValidationStoreFrontView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AddValidationStoreFrontView:AddValidationStoreFrontView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpContextView(transformInfoInterface_l)
        Self.jfields_AddValidationStoreFrontView()
        Self.newStoreFrontInterface = StoreFrontInterface(New StoreFront.jinit_StoreFront(HttpServletRequest(Self.getPageContext().getRequest())))
        If Self.newStoreFrontInterface.getName() = Null Then
            Self.newStoreFrontInterface.setName(Self.getWeblisketSession().getStoreName())
        End If
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Local valid:JBoolean = JBoolean_S.jc().TRUE_
            If Self.newStoreFrontInterface.isValid() = JBoolean_S.jc().FALSE_ Then
                valid = JBoolean_S.jc().FALSE_
            End If
            If StoreFrontFactory_S.getInstance(Self.newStoreFrontInterface.getName()) <> Null Then
                valid = JBoolean_S.jc().FALSE_
            End If
            If AbFile_S.createAbFileFromAbPath(New AbPath.jinit_AbPath(Self.getStoreViewsPath(), StringUtil_S.getInstance().EMPTY_STRING)).isFile() Then
                valid = JBoolean_S.jc().FALSE_
            End If
            Return valid
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to validate form", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method getStoreViewsPath:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getMainPath())
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
        stringBuffer.append(Self.newStoreFrontInterface.getName())
        Return stringBuffer.toString()
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If Self.newStoreFrontInterface.isValid() = JBoolean_S.jc().FALSE_ Then
                stringBuffer.append(Self.newStoreFrontInterface.validationInfo())
            End If
            If StoreFrontFactory_S.getInstance(Self.newStoreFrontInterface.getName()) <> Null Then
                stringBuffer.append("Store name already used<br/>")
            End If
            If AbFile_S.createAbFileFromAbPath(New AbPath.jinit_AbPath(Self.getStoreViewsPath(), StringUtil_S.getInstance().EMPTY_STRING)).isFile() Then
                stringBuffer.append("Store name clashes with template name<br/>")
            End If
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Validating Form"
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

Type AddValidationStoreFrontView_S
    Global jinst:AddValidationStoreFrontView_S

    Function jc:AddValidationStoreFrontView_S()
        If jinst = Null Then
            jinst = New AddValidationStoreFrontView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

