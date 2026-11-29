' Generated Code Do Not Modify
' package admin.taghelpers
' juses AbContext TagHelperInterface LogUtil ServiceClientInformationInterfaceFactory AbeClientInformationInterface HttpServletRequest SearchParams TransformInfoData HashMap PageContext StoreFrontData LogConfigTypes LogConfigTypeFactory StoreFrontFactory StoreFrontInterface AdminEmailInfo BasicEmailInfo StoreEmailInfo EmailInfo AdminUserEmailEventHandlerSingletons UserEmailEventNameData UserEmailEventHandler StoreAdminUserEmailEventHandlerSingletons Exception AcceptableResponseGenerator SearchRequest ProductListingFactory AbPath StringUtil URLGLOBALS AbPathData FileUtil

Type StaticPagesRequestHelper Extends AbContext Implements TagHelperInterface
    ' logUtil is the field of AbContext
    Field abeClientInformation_StaticPagesRequestHelper:AbeClientInformationInterface
    Field request_StaticPagesRequestHelper:HttpServletRequest
    Field storeName_StaticPagesRequestHelper:String
    Field searchParams_StaticPagesRequestHelper_t:SearchParams
    Field xslFile_StaticPagesRequestHelper:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StaticPagesRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.abeClientInformation_StaticPagesRequestHelper = ServiceClientInformationInterfaceFactory_S.getInstance()
    End Method
    

    Method jinit_StaticPagesRequestHelper:StaticPagesRequestHelper(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_AbContext(propertiesHashMap, pageContext_l)
        Self.jfields_StaticPagesRequestHelper()
        Self.request_StaticPagesRequestHelper = HttpServletRequest(pageContext_l.getRequest())
        Self.xslFile_StaticPagesRequestHelper = String(propertiesHashMap.get(TransformInfoData_S.getInstance().TEMPLATEFILENAME))
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.storeName_StaticPagesRequestHelper = Self.request_StaticPagesRequestHelper.getParameter(StoreFrontData_S.getInstance().NAME)
        Self.searchParams_StaticPagesRequestHelper_t = New SearchParams.jinit_SearchParams(Self.request_StaticPagesRequestHelper)
    End Method
    

    Method email()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
                Self.logUtil_t.putF("Generated Static Pages Notification Email", Self, "email")
            End If
            Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(Self.storeName_StaticPagesRequestHelper)
            Local adminEmailSubject:String = "Generated Static Pages Email Notification"
            Local adminEmailTextBody:String = "Generated static pages for store: " + Self.storeName_StaticPagesRequestHelper
            Local adminBasicEmailInfo:BasicEmailInfo = BasicEmailInfo(New AdminEmailInfo.jinit_AdminEmailInfo(adminEmailSubject, adminEmailTextBody))
            Local storeAdminBasicEmailInfo:BasicEmailInfo = BasicEmailInfo(New StoreEmailInfo.jinit_StoreEmailInfo(storeFrontInterface_l, adminEmailSubject, adminEmailTextBody))
            Local storeAdminEmailInfo:EmailInfo = New EmailInfo.jinit_EmailInfo(storeAdminBasicEmailInfo)
            Local adminEmailInfo_l:EmailInfo = New EmailInfo.jinit_EmailInfo(adminBasicEmailInfo)
            Local adminUserEmailEventHandler:UserEmailEventHandler = AdminUserEmailEventHandlerSingletons_S.getInstance().getInstance(Self.abeClientInformation_StaticPagesRequestHelper, UserEmailEventNameData_S.jc().STOREGENERATINGSTATICPAGES)
            Local storeAdminUserEmailEventHandler:UserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons_S.getInstance().getInstance(UserEmailEventNameData_S.jc().STOREGENERATINGSTATICPAGES, Self.abeClientInformation_StaticPagesRequestHelper, storeFrontInterface_l)
            storeAdminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData_S.jc().STOREGENERATINGSTATICPAGES, storeAdminEmailInfo)
            adminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData_S.jc().STOREGENERATINGSTATICPAGES, adminEmailInfo_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "email", e)
            End If
        End Try
    End Method
    

    Method generateStaticPages:String()
        Try
            Local contentType:String = AcceptableResponseGenerator_S.getInstance().get(Self.request_StaticPagesRequestHelper)
            Local searchRequest_l:SearchRequest = New SearchRequest.jinit_SearchRequest(Null, Self.searchParams_StaticPagesRequestHelper_t, Self.xslFile_StaticPagesRequestHelper, contentType, Self.getPropertiesHashMap(), Self.getPageContext())
            Local success:String = ProductListingFactory_S.getInstance(searchRequest_l).generateAll(Self.storeName_StaticPagesRequestHelper)
            Self.email()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "generateStaticPages()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to generate staticpages table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "generateStaticPages()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method makePublic:String()
        Try
            Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(Self.storeName_StaticPagesRequestHelper)
            Local fromAbPath:AbPath = New AbPath.jinit_AbPath(storeFrontInterface_l.getTestHtmlPath() + storeFrontInterface_l.getStaticPath(), StringUtil_S.getInstance().EMPTY_STRING)
            Local toAbPath:AbPath = New AbPath.jinit_AbPath(((URLGLOBALS_S.getWebappPath() + storeFrontInterface_l.getName()) + AbPathData_S.getInstance().SEPARATOR) + storeFrontInterface_l.getStaticPath(), StringUtil_S.getInstance().EMPTY_STRING)
            FileUtil_S.getInstance().copy(fromAbPath, toAbPath)
            Local success:String = "Made Public"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "makePublic()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to makePublic"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "makePublic()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type StaticPagesRequestHelper_S
    Global jinst:StaticPagesRequestHelper_S

    Function jc:StaticPagesRequestHelper_S()
        If jinst = Null Then
            jinst = New StaticPagesRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

