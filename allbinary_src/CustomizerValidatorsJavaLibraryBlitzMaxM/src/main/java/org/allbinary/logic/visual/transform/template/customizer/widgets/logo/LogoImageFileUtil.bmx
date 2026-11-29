' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
' juses Directory AbPath Exception AbFile FileUtil ByteArrayInputStream FileItem

Type LogoImageFileUtil Extends JObject
    Field directory_LogoImageFileUtil_t:Directory
    Field fileName_LogoImageFileUtil:String
    Field imageFileAbPath_LogoImageFileUtil:AbPath

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogoImageFileUtil()
        Self.directory_LogoImageFileUtil_t = Directory_S.getInstance()
    End Method
    

    Method jinit_LogoImageFileUtil:LogoImageFileUtil(imageAbPath:AbPath, imageFile:String)
        Self.jfields_LogoImageFileUtil()
        Self.fileName_LogoImageFileUtil = imageFile
        Self.imageFileAbPath_LogoImageFileUtil = imageAbPath
        Return Self
    End Method
    

    Method saveFiles(fileItem_l:FileItem)
        If Self.fileName_LogoImageFileUtil = Null Then
            Throw New Exception.jinit_Exception("Image File Name Was Null")
        End If
        If (Not Self.directory_LogoImageFileUtil_t.create(Self.imageFileAbPath_LogoImageFileUtil)) Then
            Throw New Exception.jinit_Exception("Unable to save file to non creatable directory")
        End If
        Local originalImageFile:AbFile = AbFile_S.createAbFile(Self.imageFileAbPath_LogoImageFileUtil.toString() + Self.fileName_LogoImageFileUtil)
        originalImageFile.createNewFile()
        FileUtil_S.getInstance().write(New ByteArrayInputStream.jinit_ByteArrayInputStream(fileItem_l.get()), originalImageFile)
    End Method
End Type

Type LogoImageFileUtil_S
    Global jinst:LogoImageFileUtil_S

    Function jc:LogoImageFileUtil_S()
        If jinst = Null Then
            jinst = New LogoImageFileUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

