' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses URIResolver LogUtil URIResolverStrings BasicUriResolver StringMaker URLGLOBALS FREEBLISKET_PATH_GLOBALS AbPathData AbFilePath AbPath LogConfigTypes LogConfigTypeFactory StreamSource CryptFileReader TransformInfoTemplateData TransformerException Exception Source

Type ContextUriResolver Extends JObject Implements URIResolver
    Field logUtil_t:LogUtil
    Field uriResolverStrings_ContextUriResolver_t:URIResolverStrings
    Field basicURIResolver_ContextUriResolver_t:BasicUriResolver

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ContextUriResolver()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.uriResolverStrings_ContextUriResolver_t = URIResolverStrings_S.getInstance()
    End Method
    

    Method jinit_ContextUriResolver:ContextUriResolver(basicURIResolver_l:BasicUriResolver)
        Self.jfields_ContextUriResolver()
        Self.basicURIResolver_ContextUriResolver_t = basicURIResolver_l
        Return Self
    End Method
    

    Method resolve:Source(href:String, base:String)
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(URLGLOBALS_S.getMainPath())
            stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
            stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().INSTALLPATH)
            stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
            stringBuffer.append(href)
            Local fileAbPath:AbPath = New AbFilePath.jinit_AbFilePath(stringBuffer.toString())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().XMLLOGGING) Then
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(Self.uriResolverStrings_ContextUriResolver_t.ATTEMPT)
                stringBuffer.append(href)
                stringBuffer.append(Self.uriResolverStrings_ContextUriResolver_t.BASE)
                stringBuffer.append(base)
                stringBuffer.append(Self.uriResolverStrings_ContextUriResolver_t.NEW_PATH)
                stringBuffer.append(fileAbPath.toString())
                stringBuffer.append(Self.uriResolverStrings_ContextUriResolver_t.NOTE)
                stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
                stringBuffer.append(Self.uriResolverStrings_ContextUriResolver_t.URL_GLOBAL)
                stringBuffer.append(Self.uriResolverStrings_ContextUriResolver_t.REQUIRED_EXTENSION)
                stringBuffer.append(Self.basicURIResolver_ContextUriResolver_t.getExtension())
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.uriResolverStrings_ContextUriResolver_t.RESOLVE)
            End If
            Return New StreamSource.jinit_StreamSource(New CryptFileReader.jinit_CryptFileReader(TransformInfoTemplateData_S.getInstance().UNCRYPTED_EXTENSION, TransformInfoTemplateData_S.getInstance().ENCRYPTED_EXTENSION).getInputStream(fileAbPath))
        Catch e:TransformerException
            Throw e
        Catch e:Exception
            Throw New TransformerException.jinit_TransformerException(e)
        End Try
        Return Null
    End Method
    

    Method toString:String()
        Try
            Return ((URLGLOBALS_S.getMainPath() + FREEBLISKET_PATH_GLOBALS_S.getInstance().INSTALLPATH) + Self.uriResolverStrings_ContextUriResolver_t.IMPORT_URL)
        Catch e:Exception
            Return "ContextUriResolver - Does not work without webapp path should be changed"
        End Try
        Return ""
    End Method
End Type

Type ContextUriResolver_S
    Global jinst:ContextUriResolver_S

    Function jc:ContextUriResolver_S()
        If jinst = Null Then
            jinst = New ContextUriResolver_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

