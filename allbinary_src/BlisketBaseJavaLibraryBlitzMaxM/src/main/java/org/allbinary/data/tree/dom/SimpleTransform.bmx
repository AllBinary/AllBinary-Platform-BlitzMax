' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses AbPath AbFileLocalInputStream AbFile DomDocumentHelper Document XslHelper StreamSource StringBufferInputStream XmlDocumentHelper Exception

Type SimpleTransform Extends JObject
    Field xsltFilePath_SimpleTransform:AbPath
    Field dataFilePath_SimpleTransform:AbPath
    

    Method jinit_SimpleTransform:SimpleTransform(xsltFilePath:AbPath, dataFilePath:AbPath)
        Self.xsltFilePath_SimpleTransform = xsltFilePath
        Self.dataFilePath_SimpleTransform = dataFilePath
        Return Self
    End Method
    

    Method transform:String()
        Local inputStream:AbFileLocalInputStream = New AbFileLocalInputStream.jinit_AbFileLocalInputStream(AbFile_S.createAbFileFromAbPath(Self.xsltFilePath_SimpleTransform))
        Local document_l:Document = DomDocumentHelper_S.create(New AbFileLocalInputStream.jinit_AbFileLocalInputStream(AbFile_S.createAbFileFromAbPath(Self.dataFilePath_SimpleTransform)))
        Local result:String = XslHelper_S.getInstance().translate(New StreamSource.jinit_StreamSource(inputStream), New StreamSource.jinit_StreamSource(New StringBufferInputStream.jinit_StringBufferInputStream(XmlDocumentHelper_S.toString(document_l))))
        Return result
    End Method
End Type

Type SimpleTransform_S
    Global jinst:SimpleTransform_S

    Function jc:SimpleTransform_S()
        If jinst = Null Then
            jinst = New SimpleTransform_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

