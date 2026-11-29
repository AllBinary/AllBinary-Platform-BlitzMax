' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform
' juses BasicTransformerInterface LogUtil CommonStrings TransformInfoInterface InputStream URIResolver Exception StreamSource LogConfigTypes LogConfigTypeFactory XslHelper StringBufferInputStream TransformInfoObjectConfigGeneratorFactory TransformInfoObjectConfigGenerator

Type AbTransformer Extends JObject Implements BasicTransformerInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field transformInfoInterface_AbTransformer_t:TransformInfoInterface
    Field inputStream_AbTransformer_t:InputStream
    Field uriResolver_AbTransformer_t:URIResolver

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbTransformer()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_AbTransformer:AbTransformer(transformInfoInterface_l:TransformInfoInterface)
        Self.jfields_AbTransformer()
        Self.transformInfoInterface_AbTransformer_t = transformInfoInterface_l
        Return Self
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Self.transformInfoInterface_AbTransformer_t
    End Method
    

    Method setInputStream(inputStream_l:InputStream)
        Self.inputStream_AbTransformer_t = inputStream_l
    End Method
    

    Method setURIResolver(uriResolver_l:URIResolver)
        Self.uriResolver_AbTransformer_t = uriResolver_l
    End Method
    

    Method getInputStream:InputStream()
        Return Self.inputStream_AbTransformer_t
    End Method
    

    Method getURIResolver:URIResolver()
        Return Self.uriResolver_AbTransformer_t
    End Method
    

    Method getStreamSource:StreamSource()
        Return New StreamSource.jinit_StreamSource(Self.getInputStream())
    End Method
    

    Method translate:String(xmlDocumentStr:String)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().XMLLOGGING) Then
                Self.logUtil_t.putF("xml: ~n" + xmlDocumentStr, Self, "translate(String xmlDocumentStr)")
            End If
            If Self.getURIResolver() = Null Then
                Throw New Exception.jinit_Exception("No URIResolver")
            End If
            Local result:String = XslHelper_S.getInstance().translate(Self.getURIResolver(), New StreamSource.jinit_StreamSource(Self.getInputStream()), New StreamSource.jinit_StreamSource(New StringBufferInputStream.jinit_StringBufferInputStream(xmlDocumentStr)))
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().XSLLOGGING) Then
                Self.logUtil_t.putF("translated xml: " + result, Self, "translate(String xmlDocumentStr)")
            End If
            Local transformInfoObjectConfigGeneratorInterface:TransformInfoObjectConfigGenerator = TransformInfoObjectConfigGeneratorFactory_S.getInstance().getInstance(Self.getTransformInfoInterface())
            Return transformInfoObjectConfigGeneratorInterface.process(result)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.transformInfoInterface_AbTransformer_t.log(), Self, "translate(document)", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type AbTransformer_S
    Global jinst:AbTransformer_S

    Function jc:AbTransformer_S()
        If jinst = Null Then
            jinst = New AbTransformer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

