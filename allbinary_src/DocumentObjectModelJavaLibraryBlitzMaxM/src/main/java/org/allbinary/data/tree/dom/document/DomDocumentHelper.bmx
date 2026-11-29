' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom.document
' juses CommonPhoneStrings JSystem DocumentBuilderFactory DocumentBuilder Document Exception InputStream StringBufferInputStream

Type DomDocumentHelper Extends JObject
    

    Method jinit_DomDocumentHelper:DomDocumentHelper()
        Return Self
    End Method
End Type

Type DomDocumentHelper_S
    Global jinst:DomDocumentHelper_S

    Function jc:DomDocumentHelper_S()
        If jinst = Null Then
            jinst = New DomDocumentHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function init()
        Local commonPhoneStrings_l:CommonPhoneStrings = CommonPhoneStrings_S.getInstance()
        JSystem_S.setProperty("jdk.xml.maxElementDepth", commonPhoneStrings_l.ZERO)
        JSystem_S.setProperty("jdk.xml.xpathExprOpLimit", commonPhoneStrings_l.ZERO)
        JSystem_S.setProperty("jdk.xml.xpathTotalOpLimit", commonPhoneStrings_l.ZERO)
        Local LIMIT:String = "500000"
        JSystem_S.setProperty("jdk.xml.maxGeneralEntitySizeLimit", LIMIT)
        JSystem_S.setProperty("jdk.xml.totalEntitySizeLimit", LIMIT)
    End Function
    

    Function create:Document()
        Try
            Local factory:DocumentBuilderFactory = DocumentBuilderFactory_S.newInstance()
            Local builder:DocumentBuilder = factory.newDocumentBuilder()
            Local document_l:Document = builder.newDocument()
            Return document_l
        Catch e:Exception
            Return Null
        End Try
        Return Null
    End Function
    

    Function create:Document(inputStream_l:InputStream)
        Try
            Local factory:DocumentBuilderFactory = DocumentBuilderFactory_S.newInstance()
            Local builder:DocumentBuilder = factory.newDocumentBuilder()
            Local document_l:Document = builder.parse(inputStream_l)
            Return document_l
        Catch e:Exception
            Throw e
        End Try
        Return Null
    End Function
    

    Function create:Document(xmlString:String)
        Try
            Local factory:DocumentBuilderFactory = DocumentBuilderFactory_S.newInstance()
            Local builder:DocumentBuilder = factory.newDocumentBuilder()
            Local document_l:Document = builder.parse(New StringBufferInputStream.jinit_StringBufferInputStream(xmlString))
            Return document_l
        Catch e:Exception
            Throw e
        End Try
        Return Null
    End Function
End Type

