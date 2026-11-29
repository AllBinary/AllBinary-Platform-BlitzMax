' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses URIResolver LogUtil URIResolverStrings BasicUriResolver TransformInfoInterface StringMaker TransformInfoHttpStoreInterface URLGLOBALS FREEBLISKET_PATH_GLOBALS AbPathData AbFilePath AbPath LogConfigTypes LogConfigTypeFactory StreamSource CryptFileReader TransformInfoTemplateData TransformerException Exception Source

Type StoreUriResolver Extends JObject Implements URIResolver
    Field logUtil_t:LogUtil
    Field uriResolverStrings_StoreUriResolver_t:URIResolverStrings
    Field basicURIResolver_StoreUriResolver_t:BasicUriResolver
    Field parentTransformInfoInterface_StoreUriResolver:TransformInfoInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreUriResolver()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.uriResolverStrings_StoreUriResolver_t = URIResolverStrings_S.getInstance()
    End Method
    

    Method jinit_StoreUriResolver:StoreUriResolver(parentTransformInfoInterface:TransformInfoInterface, basicURIResolver_l:BasicUriResolver)
        Self.jfields_StoreUriResolver()
        Self.parentTransformInfoInterface_StoreUriResolver = parentTransformInfoInterface
        Self.basicURIResolver_StoreUriResolver_t = basicURIResolver_l
        Return Self
    End Method
    

    Method resolve:Source(href:String, base:String)
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            Local transformInfoHttpStoreInterface_l:TransformInfoHttpStoreInterface = TransformInfoHttpStoreInterface(Self.parentTransformInfoInterface_StoreUriResolver)
            stringBuffer.append(URLGLOBALS_S.getMainPath()).append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH).append(transformInfoHttpStoreInterface_l.getStoreName()).append(AbPathData_S.getInstance().SEPARATOR).append(href)
            Local fileAbPath:AbPath = AbPath(New AbFilePath.jinit_AbFilePath(stringBuffer.toString()))
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().XMLLOGGING) Then
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(Self.uriResolverStrings_StoreUriResolver_t.ATTEMPT)
                stringBuffer.append(href)
                stringBuffer.append(Self.uriResolverStrings_StoreUriResolver_t.BASE)
                stringBuffer.append(base)
                stringBuffer.append(Self.uriResolverStrings_StoreUriResolver_t.NEW_PATH)
                stringBuffer.append(fileAbPath.toString())
                stringBuffer.append(Self.uriResolverStrings_StoreUriResolver_t.NOTE)
                stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
                stringBuffer.append(Self.uriResolverStrings_StoreUriResolver_t.URL_GLOBAL)
                stringBuffer.append(Self.uriResolverStrings_StoreUriResolver_t.REQUIRED_EXTENSION)
                stringBuffer.append(Self.basicURIResolver_StoreUriResolver_t.getExtension())
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.uriResolverStrings_StoreUriResolver_t.RESOLVE)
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
            Return ((URLGLOBALS_S.getMainPath() + FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH) + "{Store Name if Any}/{import url}")
        Catch e:Exception
            Return "StoreUriResolver - Does not work without webapp path should be changed"
        End Try
        Return ""
    End Method
End Type

Type StoreUriResolver_S
    Global jinst:StoreUriResolver_S

    Function jc:StoreUriResolver_S()
        If jinst = Null Then
            jinst = New StoreUriResolver_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

