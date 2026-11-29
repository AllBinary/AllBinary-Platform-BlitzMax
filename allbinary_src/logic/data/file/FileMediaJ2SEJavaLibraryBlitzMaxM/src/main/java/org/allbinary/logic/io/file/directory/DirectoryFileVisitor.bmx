' Generated Code Do Not Modify
' package org.allbinary.logic.io.file.directory
' juses VisitorInterface FileFilter JBoolean File

Type DirectoryFileVisitor Extends JObject Implements VisitorInterface, FileFilter
    

    Method jinit_DirectoryFileVisitor:DirectoryFileVisitor()
        Return Self
    End Method
    

    Method accept:Int(arg0:File)
        Return (JBoolean(Self.visit(arg0))).booleanValue()
    End Method
    

    Method visit:Object(anyType:Object)
        Local file_l:File = File(anyType)
        Local index:Int = 1
        Local aFile:File = file_l.getParentFile()
        #jl1
        While (JR.setO(aFile, aFile.getParentFile())) <> Null
            index :+ 1
        Wend
        If file_l.isDirectory() And (index < 5) Then
            Return JBoolean_S.jc().TRUE_
        End If
        Return JBoolean_S.jc().FALSE_
    End Method
End Type

Type DirectoryFileVisitor_S
    Global jinst:DirectoryFileVisitor_S

    Function jc:DirectoryFileVisitor_S()
        If jinst = Null Then
            jinst = New DirectoryFileVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

