' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform
' juses CompositeTransformInfoInterface InputStream URIResolver StreamSource Exception

Interface BasicTransformerInterface Extends CompositeTransformInfoInterface
    Method setInputStream(inputStream_l:InputStream)
    Method setURIResolver(uriResolver_l:URIResolver)
    Method getStreamSource:StreamSource()
    Method getInputStream:InputStream()
    Method getURIResolver:URIResolver()
    Method translate:String(xmlDocumentStr:String)
End Interface

Type BasicTransformerInterface_S
    Global jinst:BasicTransformerInterface_S

    Function jc:BasicTransformerInterface_S()
        If jinst = Null Then
            jinst = New BasicTransformerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

