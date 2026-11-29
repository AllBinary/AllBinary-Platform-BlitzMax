' Generated Code Do Not Modify
' package org.allbinary.logic.io.file.filter
' juses FileFilter VisitorInterface FileWrapperUtil AbFile JBoolean File

Type VisitorFileFilter Extends JObject Implements FileFilter
    Field booleanVisitorInterface_VisitorFileFilter:VisitorInterface
    

    Method jinit_VisitorFileFilter:VisitorFileFilter(booleanVisitorInterface:VisitorInterface)
        Self.booleanVisitorInterface_VisitorFileFilter = booleanVisitorInterface
        Return Self
    End Method
    

    Method accept:Int(file_l:File)
        Local abFile_l:AbFile = FileWrapperUtil_S.wrapFile(file_l)
        Local isFileAcceptable:Int = (JBoolean(Self.booleanVisitorInterface_VisitorFileFilter.visit(abFile_l))).booleanValue()
        Return (isFileAcceptable Or file_l.isDirectory())
    End Method
    

    Method accept:Int(file_l:AbFile)
        Local isFileAcceptable:Int = (JBoolean(Self.booleanVisitorInterface_VisitorFileFilter.visit(file_l))).booleanValue()
        Return (isFileAcceptable Or file_l.isDirectory())
    End Method
End Type

Type VisitorFileFilter_S
    Global jinst:VisitorFileFilter_S

    Function jc:VisitorFileFilter_S()
        If jinst = Null Then
            jinst = New VisitorFileFilter_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

