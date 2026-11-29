' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses AbFile Exception AbPath ByteArrayOutputStream XslHelper StreamSource StreamResult

Type AbXslHelper Extends JObject

    Method jinit_AbXslHelper:AbXslHelper()
        Return Self
    End Method
    

    Method translate:String(xslFile:AbFile, xmlFile:AbFile)
        Return Self.translate(xslFile.getAbsolutePath(), xmlFile.getAbsolutePath())
    End Method
    

    Method translate:String(xslPath:AbPath, xmlPath:AbPath)
        Return Self.translate(xslPath.getPath(), xmlPath.getPath())
    End Method
    

    Method translate:String(xsltFilePath:String, xmlFilePath:String)
        Try
            Local outputStream:ByteArrayOutputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
            Return XslHelper_S.getInstance().translate(New StreamSource.jinit_StreamSource(xsltFilePath), New StreamSource.jinit_StreamSource(xmlFilePath), New StreamResult.jinit_StreamResult(outputStream)).toString()
        Catch e:Exception
            Throw e
        End Try
        Return ""
    End Method
End Type

Type AbXslHelper_S
    Global jinst:AbXslHelper_S
    Field instance:AbXslHelper

    Function jc:AbXslHelper_S()
        If jinst = Null Then
            jinst = New AbXslHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AbXslHelper.jinit_AbXslHelper()
    End Method
    

    Function getInstance:AbXslHelper()
        Return AbXslHelper_S.jc().instance
    End Function
End Type

