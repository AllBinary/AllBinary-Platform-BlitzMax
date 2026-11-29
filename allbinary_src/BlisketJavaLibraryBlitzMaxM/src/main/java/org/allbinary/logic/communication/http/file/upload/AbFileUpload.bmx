' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.file.upload
' juses FileUpload FileItemFactory ServletRequestContext FileItemIterator HttpServletRequest FileUploadException IOException

Type AbFileUpload Extends FileUpload
    

    Method jinit_AbFileUpload:AbFileUpload(fileItemFactory_l:FileItemFactory)
        Self.jinit_FileUpload(fileItemFactory_l)
        Return Self
    End Method
    

    Method getItemIterator:FileItemIterator(request:HttpServletRequest)
        Return Super.getItemIterator(New ServletRequestContext.jinit_ServletRequestContext(request))
    End Method
End Type

Type AbFileUpload_S
    Global jinst:AbFileUpload_S

    Function jc:AbFileUpload_S()
        If jinst = Null Then
            jinst = New AbFileUpload_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

