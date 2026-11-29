' Generated Code Do Not Modify
' package org.allbinary.logic.io.file.visitor
' juses BooleanFileVisitor BasicArrayList JBoolean AbFile

Type IncludeFileExtensionsBooleanFileVisitor Extends BooleanFileVisitor
    

    Method jinit_IncludeFileExtensionsBooleanFileVisitor:IncludeFileExtensionsBooleanFileVisitor(filterStringBasicArrayList:BasicArrayList)
        Self.jinit_BooleanFileVisitor(filterStringBasicArrayList)
        Return Self
    End Method
    

    Method visit:JBoolean(file:AbFile)
        If Self.getFilterStringBasicArrayList().size() = 0 Then
            Return JBoolean_S.jc().FALSE_
        End If
        Return Super.visit(file)
    End Method
    

    Method visit:JBoolean(file:AbFile, fileNameString:String)
        Local fileNameAndExtension:String = file.getPath()
        If (fileNameAndExtension).Length > (fileNameString).Length Then
            Local startIndex:Int = (fileNameAndExtension).Length - (fileNameString).Length
            Local fileName:String = (fileNameAndExtension)[startIndex..]
            If (fileName).Compare(fileNameString) = 0 Then
                Return JBoolean_S.jc().TRUE_
            End If
        End If
        Return JBoolean_S.jc().FALSE_
    End Method
End Type

Type IncludeFileExtensionsBooleanFileVisitor_S
    Global jinst:IncludeFileExtensionsBooleanFileVisitor_S

    Function jc:IncludeFileExtensionsBooleanFileVisitor_S()
        If jinst = Null Then
            jinst = New IncludeFileExtensionsBooleanFileVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

