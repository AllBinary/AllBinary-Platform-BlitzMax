' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom.document
' juses LogUtil BooleanFactory TransformerFactory Transformer OutputKeys CharacterSetData TransformerConfigurationException Exception InputSource StringReader DocumentBuilderFactory Document StringWriter Writer DOMSource StreamResult ByteArrayOutputStream

Type XmlDocumentHelper Extends JObject
    Field logUtil_t:LogUtil
    Field INDENT_NUMBER_XmlDocumentHelper:String
    Field indent_XmlDocumentHelper:Int
    Field ignoreDeclaration_XmlDocumentHelper:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_XmlDocumentHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.INDENT_NUMBER_XmlDocumentHelper = "indent-number"
    End Method
    

    Method jinit_XmlDocumentHelper:XmlDocumentHelper()
        Self.jfields_XmlDocumentHelper()
        Self.init(4, True)
        Return Self
    End Method
    

    Method init(indent:Int, ignoreDeclaration:Int)
        Self.indent_XmlDocumentHelper = indent
        Self.ignoreDeclaration_XmlDocumentHelper = ignoreDeclaration
    End Method
    

    Method createTransformer:Transformer(indent:Int, ignoreDeclaration:Int)
        Local booleanFactory_l:BooleanFactory = BooleanFactory_S.getInstance()
        Local transformerFactory_l:TransformerFactory = TransformerFactory_S.newInstance()
        transformerFactory_l.setAttribute(Self.INDENT_NUMBER_XmlDocumentHelper, indent)
        Local transformer_l:Transformer = transformerFactory_l.newTransformer()
        transformer_l.setOutputProperty(OutputKeys_S.jc().ENCODING, CharacterSetData_S.getInstance().UTF_8)
        transformer_l.setOutputProperty(OutputKeys_S.jc().OMIT_XML_DECLARATION, JR.iifS(ignoreDeclaration, booleanFactory_l.YES, booleanFactory_l.NO))
        transformer_l.setOutputProperty(OutputKeys_S.jc().INDENT, booleanFactory_l.YES)
        Return transformer_l
    End Method
    

    Method createTransformer:Transformer()
        Local currentIndent:Int = 0
        Local currentIgnoreDeclaration:Int = False
        If 1 Then
            currentIndent = Self.indent_XmlDocumentHelper
            currentIgnoreDeclaration = Self.ignoreDeclaration_XmlDocumentHelper
        End If
        Return Self.createTransformer(currentIndent, currentIgnoreDeclaration)
    End Method
    

    Method format:String(xmlString:String)
        Return Self.formatWithTransformer(xmlString, Self.createTransformer())
    End Method
    

    Method formatWithTransformer:String(xmlString:String, transformer_l:Transformer)
        Local src:InputSource = New InputSource.jinit_InputSource(New StringReader.jinit_StringReader(xmlString))
        Local document_l:Document = DocumentBuilderFactory_S.newInstance().newDocumentBuilder().parse(src)
        Local out:Writer = New StringWriter.jinit_StringWriter()
        transformer_l.transform(New DOMSource.jinit_DOMSource(document_l), New StreamResult.jinit_StreamResult(out))
        Return out.toString()
    End Method
End Type

Type XmlDocumentHelper_S
    Global jinst:XmlDocumentHelper_S
    Field instance:XmlDocumentHelper

    Function jc:XmlDocumentHelper_S()
        If jinst = Null Then
            jinst = New XmlDocumentHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New XmlDocumentHelper.jinit_XmlDocumentHelper()
    End Method
    

    Function getInstance:XmlDocumentHelper()
        Return XmlDocumentHelper_S.jc().instance
    End Function
    

    Function toString:String(document_l:Document)
        Try
            Local domSource_l:DOMSource = New DOMSource.jinit_DOMSource(document_l)
            Local byteArrayOutputStream_l:ByteArrayOutputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
            Local streamResult_l:StreamResult = New StreamResult.jinit_StreamResult(byteArrayOutputStream_l)
            Local copyTransformerFactory:TransformerFactory = TransformerFactory_S.newInstance()
            Local copyTransformer:Transformer = copyTransformerFactory.newTransformer()
            copyTransformer.transform(domSource_l, streamResult_l)
            Return byteArrayOutputStream_l.toString()
        Catch e:Exception
            Throw e
        End Try
        Return ""
    End Function
End Type

