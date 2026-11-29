' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses URIResolver LogUtil URIResolverStrings StringMaker URLGLOBALS FREEBLISKET_PATH_GLOBALS AbFilePath AbPath LogConfigTypes LogConfigTypeFactory StreamSource CryptFileReader TransformInfoTemplateData TransformerException Exception Source

Type BasicUriResolver Extends JObject Implements URIResolver
    Field logUtil_t:LogUtil
    Field uriResolverStrings_BasicUriResolver_t:URIResolverStrings
    Field extension_BasicUriResolver:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicUriResolver()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.uriResolverStrings_BasicUriResolver_t = URIResolverStrings_S.getInstance()
    End Method
    

    Method jinit_BasicUriResolver:BasicUriResolver(extension:String)
        Self.jfields_BasicUriResolver()
        Self.extension_BasicUriResolver = extension
        Return Self
    End Method
    

    Method getExtension:String()
        Return Self.extension_BasicUriResolver
    End Method
    

    Method resolve:Source(href:String, base:String)
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(URLGLOBALS_S.getMainPath())
            stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
            stringBuffer.append(href)
            Local abPath_l:AbPath = AbPath(New AbFilePath.jinit_AbFilePath(stringBuffer.toString()))
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().XMLLOGGING) Then
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(Self.uriResolverStrings_BasicUriResolver_t.ATTEMPT)
                stringBuffer.append(href)
                stringBuffer.append(Self.uriResolverStrings_BasicUriResolver_t.BASE)
                stringBuffer.append(base)
                stringBuffer.append(Self.uriResolverStrings_BasicUriResolver_t.NEW_PATH)
                stringBuffer.append(abPath_l.toString())
                stringBuffer.append(Self.uriResolverStrings_BasicUriResolver_t.NOTE)
                stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
                stringBuffer.append(Self.uriResolverStrings_BasicUriResolver_t.URL_GLOBAL)
                stringBuffer.append(Self.uriResolverStrings_BasicUriResolver_t.REQUIRED_EXTENSION)
                stringBuffer.append(Self.extension_BasicUriResolver)
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.uriResolverStrings_BasicUriResolver_t.RESOLVE)
            End If
            Return New StreamSource.jinit_StreamSource(New CryptFileReader.jinit_CryptFileReader(TransformInfoTemplateData_S.getInstance().UNCRYPTED_EXTENSION, TransformInfoTemplateData_S.getInstance().ENCRYPTED_EXTENSION).getInputStream(abPath_l))
        Catch e:TransformerException
            Throw e
        Catch e:Exception
            Throw New TransformerException.jinit_TransformerException(e)
        End Try
        Return Null
    End Method
    

    Method toString:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(URLGLOBALS_S.getMainPath())
            stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
            stringBuffer.append(Self.uriResolverStrings_BasicUriResolver_t.IMPORT_URL)
            Return stringBuffer.toString()
        Catch e:Exception
            Return "BasicUriResolver - Does not work without webapp path should be changed"
        End Try
        Return ""
    End Method
End Type

Type BasicUriResolver_S
    Global jinst:BasicUriResolver_S

    Function jc:BasicUriResolver_S()
        If jinst = Null Then
            jinst = New BasicUriResolver_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

