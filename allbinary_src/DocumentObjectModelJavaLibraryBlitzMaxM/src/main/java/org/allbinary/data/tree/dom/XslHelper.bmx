' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses TransformerFactory Transformer Exception OutputStream StreamSource StreamResult URIResolver ByteArrayOutputStream Templates StringBufferInputStream XmlDocumentHelper Document File

Type XslHelper Extends JObject
    

    Method jinit_XslHelper:XslHelper()
        Return Self
    End Method
    

    Method translate:OutputStream(xsltStreamSource:StreamSource, xmlStreamSource:StreamSource, streamResult_l:StreamResult)
        Try
            Local transformerFactory_l:TransformerFactory = TransformerFactory_S.newInstance()
            Local transformer_l:Transformer = transformerFactory_l.newTransformer(xsltStreamSource)
            transformer_l.transform(xmlStreamSource, streamResult_l)
            Return streamResult_l.getOutputStream()
        Catch e:Exception
            Throw e
        End Try
        Return Null
    End Method
    

    Method translate:OutputStream(resolver:URIResolver, xsltStreamSource:StreamSource, xmlStreamSource:StreamSource, streamResult_l:StreamResult)
        Try
            Local tFactory:TransformerFactory = TransformerFactory_S.newInstance()
            tFactory.setURIResolver(resolver)
            Local transformer_l:Transformer = tFactory.newTransformer(xsltStreamSource)
            transformer_l.transform(xmlStreamSource, streamResult_l)
            Return streamResult_l.getOutputStream()
        Catch e:Exception
            Throw e
        End Try
        Return Null
    End Method
    

    Method translateTemplate:String(templates_l:Templates, xmlStreamSource:StreamSource)
        Try
            Local outputStream_l:ByteArrayOutputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
            Local streamResult_l:StreamResult = New StreamResult.jinit_StreamResult(outputStream_l)
            templates_l.newTransformer().transform(xmlStreamSource, streamResult_l)
            Return streamResult_l.getOutputStream().toString()
        Catch e:Exception
            Throw e
        End Try
        Return ""
    End Method
    

    Method translate:String(xsltStreamSource:StreamSource, xmlDocument:Document)
        Try
            Local outputStream_l:ByteArrayOutputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
            Return Self.translate(xsltStreamSource, New StreamSource.jinit_StreamSource(New StringBufferInputStream.jinit_StringBufferInputStream(XmlDocumentHelper_S.toString(xmlDocument))), New StreamResult.jinit_StreamResult(outputStream_l)).toString()
        Catch e:Exception
            Throw e
        End Try
        Return ""
    End Method
    

    Method translate:String(xsltStreamSource:StreamSource, xmlStreamSource:StreamSource)
        Try
            Local outputStream_l:ByteArrayOutputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
            Return Self.translate(xsltStreamSource, xmlStreamSource, New StreamResult.jinit_StreamResult(outputStream_l)).toString()
        Catch e:Exception
            Throw e
        End Try
        Return ""
    End Method
    

    Method translate:String(resolver:URIResolver, xsltStreamSource:StreamSource, xmlStreamSource:StreamSource)
        Try
            Local outputStream_l:ByteArrayOutputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
            Return Self.translate(resolver, xsltStreamSource, xmlStreamSource, New StreamResult.jinit_StreamResult(outputStream_l)).toString()
        Catch e:Exception
            Throw e
        End Try
        Return ""
    End Method
    

    Method export_(outputFile:File, xsltFilePath:String, xmlDocument:Document)
        Try
            outputFile.createNewFile()
            Self.translate(New StreamSource.jinit_StreamSource(xsltFilePath), New StreamSource.jinit_StreamSource(New StringBufferInputStream.jinit_StringBufferInputStream(XmlDocumentHelper_S.toString(xmlDocument))), New StreamResult.jinit_StreamResult(outputFile))
        Catch e:Exception
            Throw e
        End Try
    End Method
End Type

Type XslHelper_S
    Global jinst:XslHelper_S
    Field instance:XslHelper

    Function jc:XslHelper_S()
        If jinst = Null Then
            jinst = New XslHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New XslHelper.jinit_XslHelper()
    End Method
    

    Function getInstance:XslHelper()
        Return XslHelper_S.jc().instance
    End Function
End Type

