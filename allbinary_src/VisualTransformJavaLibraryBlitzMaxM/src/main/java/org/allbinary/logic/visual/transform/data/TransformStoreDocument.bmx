' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.data
' juses TransformHttpRequestDocument LogUtil LogConfigTypes LogConfigTypeFactory StoreFrontViewFactory RequestParams HttpServletRequest Exception PageContext WeblisketSession SearchRequest

Type TransformStoreDocument Extends TransformHttpRequestDocument
    ' logUtil is the field of TransformHttpRequestDocument

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformStoreDocument()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformStoreDocument:TransformStoreDocument(pageContext_l:PageContext, weblisketSession_l:WeblisketSession)
        Self.jinit_TransformHttpRequestDocument(pageContext_l, weblisketSession_l)
        Self.jfields_TransformStoreDocument()
        Try
            Local storeName:String = weblisketSession_l.getStoreName()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Using Session StoreName: " + storeName, Self, Self.commonStrings_t.CONSTRUCTOR)
            End If
            Self.getBaseNode().appendChild(StoreFrontViewFactory_S.getInstance(storeName).toXmlNode(Self.getDoc()))
            Self.getBaseNode().appendChild(New RequestParams.jinit_RequestParams(HttpServletRequest(pageContext_l.getRequest())).toXmlNode(Self.getDoc()))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.CONSTRUCTOR, e)
            End If
            Throw e
        End Try
        Return Self
    End Method
    

    Method jinit_TransformStoreDocument:TransformStoreDocument(searchRequest_l:SearchRequest)
        Self.jinit_TransformHttpRequestDocument(searchRequest_l)
        Self.jfields_TransformStoreDocument()
        Try
            Self.getBaseNode().appendChild(StoreFrontViewFactory_S.getInstance(searchRequest_l.getStoreFront().getName()).toXmlNode(Self.getDoc()))
            Self.getBaseNode().appendChild(searchRequest_l.getParams().getParamsNode(Self.getDoc()))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.CONSTRUCTOR, e)
            End If
            Throw e
        End Try
        Return Self
    End Method
End Type

Type TransformStoreDocument_S
    Global jinst:TransformStoreDocument_S

    Function jc:TransformStoreDocument_S()
        If jinst = Null Then
            jinst = New TransformStoreDocument_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

