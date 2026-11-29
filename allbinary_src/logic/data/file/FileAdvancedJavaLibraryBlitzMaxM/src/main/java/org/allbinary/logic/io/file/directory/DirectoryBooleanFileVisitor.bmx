' Generated Code Do Not Modify
' package org.allbinary.logic.io.file.directory
' juses VisitorInterface AbFile JBoolean

Type DirectoryBooleanFileVisitor Extends JObject Implements VisitorInterface
    

    Method jinit_DirectoryBooleanFileVisitor:DirectoryBooleanFileVisitor()
        Return Self
    End Method
    

    Method visit:Object(anyType:Object)
        Return Self.visit(AbFile(anyType))
    End Method
    

    Method visit:JBoolean(file:AbFile)
        If file.isDirectory() Then
            Return JBoolean_S.jc().TRUE_
        End If
        Return JBoolean_S.jc().FALSE_
    End Method
End Type

Type DirectoryBooleanFileVisitor_S
    Global jinst:DirectoryBooleanFileVisitor_S

    Function jc:DirectoryBooleanFileVisitor_S()
        If jinst = Null Then
            jinst = New DirectoryBooleanFileVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

