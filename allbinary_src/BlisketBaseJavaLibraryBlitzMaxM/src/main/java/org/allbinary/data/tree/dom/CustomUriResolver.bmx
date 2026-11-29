' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses URIResolver LogUtil URIResolverStrings BasicUriResolver StringMaker AbPathData AbFilePath AbPath LogConfigTypes LogConfigTypeFactory FREEBLISKET_PATH_GLOBALS StreamSource CryptFileReader TransformInfoTemplateData TransformerException Exception Source

Type CustomUriResolver Extends JObject Implements URIResolver
    Field logUtil_t:LogUtil
    Field uriResolverStrings_CustomUriResolver_t:URIResolverStrings
    Field path_CustomUriResolver:String
    Field basicURIResolver_CustomUriResolver_t:BasicUriResolver

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomUriResolver()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.uriResolverStrings_CustomUriResolver_t = URIResolverStrings_S.getInstance()
    End Method
    

    Method jinit_CustomUriResolver:CustomUriResolver(path:String, basicURIResolver_l:BasicUriResolver)
        Self.jfields_CustomUriResolver()
        Self.path_CustomUriResolver = path
        Self.basicURIResolver_CustomUriResolver_t = basicURIResolver_l
        Return Self
    End Method
    

    Method resolve:Source(href:String, base:String)
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Self.path_CustomUriResolver)
            stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
            stringBuffer.append(href)
            Local fileAbPath:AbPath = AbPath(New AbFilePath.jinit_AbFilePath(stringBuffer.toString()))
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().XMLLOGGING) Then
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(Self.uriResolverStrings_CustomUriResolver_t.ATTEMPT)
                stringBuffer.append(href)
                stringBuffer.append(Self.uriResolverStrings_CustomUriResolver_t.BASE)
                stringBuffer.append(base)
                stringBuffer.append(Self.uriResolverStrings_CustomUriResolver_t.NEW_PATH)
                stringBuffer.append(fileAbPath.toString())
                stringBuffer.append(Self.uriResolverStrings_CustomUriResolver_t.NOTE)
                stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
                stringBuffer.append(Self.uriResolverStrings_CustomUriResolver_t.URL_GLOBAL)
                stringBuffer.append(Self.uriResolverStrings_CustomUriResolver_t.REQUIRED_EXTENSION)
                stringBuffer.append(Self.basicURIResolver_CustomUriResolver_t.getExtension())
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
        Return Self.path_CustomUriResolver
    End Method
End Type

Type CustomUriResolver_S
    Global jinst:CustomUriResolver_S

    Function jc:CustomUriResolver_S()
        If jinst = Null Then
            jinst = New CustomUriResolver_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

