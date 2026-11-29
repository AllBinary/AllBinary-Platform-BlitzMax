' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom.document
' juses DomDocumentHelper AbFileInputStream Exception Document AbFile AbDataOutputStream StreamUtil TransformerFactory Transformer DOMSource DataOutputStreamFactory StreamResult

Type DomDocumentFileHelper Extends JObject
    

    Method jinit_DomDocumentFileHelper:DomDocumentFileHelper()
        Return Self
    End Method
End Type

Type DomDocumentFileHelper_S
    Global jinst:DomDocumentFileHelper_S

    Function jc:DomDocumentFileHelper_S()
        If jinst = Null Then
            jinst = New DomDocumentFileHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createDocument:Document(xmlFile:AbFile)
        Try
            Return DomDocumentHelper_S.create(AbFileInputStream_S.createFromAbFile(xmlFile))
        Catch e:Exception
            Throw e
        End Try
        Return Null
    End Function
    

    Function save(file:AbFile, document_l:Document)
        Local dataOutputStream:AbDataOutputStream = Null
        Try
            Local copyTransformerFactory:TransformerFactory = TransformerFactory_S.newInstance()
            Local copyTransformer:Transformer = copyTransformerFactory.newTransformer()
            Local domSource_l:DOMSource = New DOMSource.jinit_DOMSource(document_l)
            If file.isFile() Then
                file.delete_()
            End If
            file.createNewFile()
            dataOutputStream = DataOutputStreamFactory_S.getInstance().getInstanceForAbFile(file)
            Local streamResult_l:StreamResult = New StreamResult.jinit_StreamResult(dataOutputStream)
            copyTransformer.transform(domSource_l, streamResult_l)
            dataOutputStream.flush()
        Catch e:Exception
            Throw e
        Finally
            StreamUtil_S.getInstance().close(dataOutputStream)
        End Try
    End Function
End Type

