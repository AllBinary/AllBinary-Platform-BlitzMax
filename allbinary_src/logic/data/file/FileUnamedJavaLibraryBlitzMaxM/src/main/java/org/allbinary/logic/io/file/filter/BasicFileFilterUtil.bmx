' Generated Code Do Not Modify
' package org.allbinary.logic.io.file.filter
' juses BasicArrayListD BasicArrayList IncludeFileExtensionsBooleanFileVisitor VisitorFileFilter FileFilter

Type BasicFileFilterUtil Extends JObject
    

    Method jinit_BasicFileFilterUtil:BasicFileFilterUtil()
        Return Self
    End Method
End Type

Type BasicFileFilterUtil_S
    Global jinst:BasicFileFilterUtil_S

    Function jc:BasicFileFilterUtil_S()
        If jinst = Null Then
            jinst = New BasicFileFilterUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:FileFilter(extension:String)
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        vector.add(extension)
        Local includeFileExtensionsBooleanFileVisitor_l:IncludeFileExtensionsBooleanFileVisitor = New IncludeFileExtensionsBooleanFileVisitor.jinit_IncludeFileExtensionsBooleanFileVisitor(vector)
        Return FileFilter(New VisitorFileFilter.jinit_VisitorFileFilter(includeFileExtensionsBooleanFileVisitor_l))
    End Function
End Type

