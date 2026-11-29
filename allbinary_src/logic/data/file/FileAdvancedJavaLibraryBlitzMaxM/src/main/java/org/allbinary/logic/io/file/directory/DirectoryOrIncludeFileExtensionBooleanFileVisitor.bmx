' Generated Code Do Not Modify
' package org.allbinary.logic.io.file.directory
' juses IncludeFileExtensionsBooleanFileVisitor BasicArrayList JBoolean AbFile

Type DirectoryOrIncludeFileExtensionBooleanFileVisitor Extends IncludeFileExtensionsBooleanFileVisitor
    Field includesString_DirectoryOrIncludeFileExtensionBooleanFileVisitor:String
    

    Method jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor:DirectoryOrIncludeFileExtensionBooleanFileVisitor(filterStringBasicArrayList:BasicArrayList)
        Self.jinit_IncludeFileExtensionsBooleanFileVisitor(filterStringBasicArrayList)
        Self.includesString_DirectoryOrIncludeFileExtensionBooleanFileVisitor = Null
        Return Self
    End Method
    

    Method jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor:DirectoryOrIncludeFileExtensionBooleanFileVisitor(filterStringBasicArrayList:BasicArrayList, includesString:String)
        Self.jinit_IncludeFileExtensionsBooleanFileVisitor(filterStringBasicArrayList)
        Self.includesString_DirectoryOrIncludeFileExtensionBooleanFileVisitor = includesString
        Return Self
    End Method
    

    Method visit:JBoolean(file:AbFile)
        If file.isDirectory() Then
            Return JBoolean_S.jc().TRUE_
        End If
        If (Self.includesString_DirectoryOrIncludeFileExtensionBooleanFileVisitor = Null) Or (JR.indexOf(file.getAbsolutePath(), Self.includesString_DirectoryOrIncludeFileExtensionBooleanFileVisitor) >= 0) Then
            Return Super.visit(file)
        Else
            Return JBoolean_S.jc().FALSE_
        End If
        Return Null
    End Method
End Type

Type DirectoryOrIncludeFileExtensionBooleanFileVisitor_S
    Global jinst:DirectoryOrIncludeFileExtensionBooleanFileVisitor_S

    Function jc:DirectoryOrIncludeFileExtensionBooleanFileVisitor_S()
        If jinst = Null Then
            jinst = New DirectoryOrIncludeFileExtensionBooleanFileVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

