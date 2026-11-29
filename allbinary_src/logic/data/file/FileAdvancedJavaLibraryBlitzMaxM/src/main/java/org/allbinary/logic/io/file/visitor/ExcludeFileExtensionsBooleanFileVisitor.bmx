' Generated Code Do Not Modify
' package org.allbinary.logic.io.file.visitor
' juses BooleanFileVisitor BasicArrayList JBoolean AbFile

Type ExcludeFileExtensionsBooleanFileVisitor Extends BooleanFileVisitor
    

    Method jinit_ExcludeFileExtensionsBooleanFileVisitor:ExcludeFileExtensionsBooleanFileVisitor(filterStringBasicArrayList:BasicArrayList)
        Self.jinit_BooleanFileVisitor(filterStringBasicArrayList)
        Return Self
    End Method
    

    Method visit:JBoolean(file:AbFile)
        If Self.getFilterStringBasicArrayList().size() = 0 Then
            Return JBoolean_S.jc().TRUE_
        End If
        Return Super.visit(file)
    End Method
    

    Method visit:JBoolean(file:AbFile, fileNameString:String)
        Local fileNameAndExtension:String = file.getPath()
        If (fileNameAndExtension).Length > (fileNameString).Length Then
            Local startIndex:Int = (fileNameAndExtension).Length - (fileNameString).Length
            Local fileName:String = (fileNameAndExtension)[startIndex..]
            If (fileName).Compare(fileNameString) = 0 Then
                Return JBoolean_S.jc().FALSE_
            End If
        End If
        Return JBoolean_S.jc().TRUE_
    End Method
End Type

Type ExcludeFileExtensionsBooleanFileVisitor_S
    Global jinst:ExcludeFileExtensionsBooleanFileVisitor_S

    Function jc:ExcludeFileExtensionsBooleanFileVisitor_S()
        If jinst = Null Then
            jinst = New ExcludeFileExtensionsBooleanFileVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

