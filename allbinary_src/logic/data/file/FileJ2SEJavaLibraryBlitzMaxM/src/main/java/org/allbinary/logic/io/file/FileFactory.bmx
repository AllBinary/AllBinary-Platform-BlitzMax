' Generated Code Do Not Modify
' package org.allbinary.logic.io.file
' juses AbFile Exception

Type FileFactory Extends JObject

    Method jinit_FileFactory:FileFactory()
        Return Self
    End Method
    

    Method getInstance:AbFile(filePath:String)
        Return AbFile_S.createAbFileFromRawPath(filePath)
    End Method
    

    Method getInstance:AbFile(file:AbFile, childFilePath:String)
        Return AbFile_S.createAbFileWithChild(file, childFilePath)
    End Method
    

    Method isFile:Int(path:String)
        Local file:AbFile = AbFile_S.createAbFile(path)
        If file.exists() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
End Type

Type FileFactory_S
    Global jinst:FileFactory_S
    Field instance:FileFactory

    Function jc:FileFactory_S()
        If jinst = Null Then
            jinst = New FileFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FileFactory.jinit_FileFactory()
    End Method
    

    Function getInstance:FileFactory()
        Return FileFactory_S.jc().instance
    End Function
End Type

