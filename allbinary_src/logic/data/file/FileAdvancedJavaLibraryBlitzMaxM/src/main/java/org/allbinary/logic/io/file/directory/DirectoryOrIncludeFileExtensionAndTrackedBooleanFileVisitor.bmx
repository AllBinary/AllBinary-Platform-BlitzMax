' Generated Code Do Not Modify
' package org.allbinary.logic.io.file.directory
' juses IncludeFileExtensionsBooleanFileVisitor TrackedStrings GitProcessHelper BasicArrayList JBoolean AbFile CommonDataFileStrings BasicArrayListD JSystem

Type DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor Extends IncludeFileExtensionsBooleanFileVisitor
    Field trackedStrings_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_t:TrackedStrings
    Field gitProcessHelper_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_t:GitProcessHelper
    Field includesString_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor()
        Self.trackedStrings_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_t = TrackedStrings_S.getInstance()
        Self.gitProcessHelper_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_t = GitProcessHelper_S.getInstance()
    End Method
    

    Method jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor:DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(filterStringBasicArrayList:BasicArrayList)
        Self.jinit_IncludeFileExtensionsBooleanFileVisitor(filterStringBasicArrayList)
        Self.jfields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor()
        Self.includesString_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor = Null
        Return Self
    End Method
    

    Method jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor:DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(filterStringBasicArrayList:BasicArrayList, includesString:String)
        Self.jinit_IncludeFileExtensionsBooleanFileVisitor(filterStringBasicArrayList)
        Self.jfields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor()
        Self.includesString_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor = includesString
        Return Self
    End Method
    

    Method visit:JBoolean(file:AbFile)
        If file.isDirectory() Then
            Return JBoolean_S.jc().TRUE_
        End If
        If (Self.includesString_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor = Null) Or (JR.indexOf(file.getAbsolutePath(), Self.includesString_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor) >= 0) Then
            Return Super.visit(file)
        Else
            Return JBoolean_S.jc().FALSE_
        End If
        Return Null
    End Method
    

    Method visit:JBoolean(file:AbFile, fileNameString:String)
        Local filePath:String = file.getPath()
        If Super.visit(file, fileNameString) Then
            If (Not (((filePath).Contains(Self.trackedStrings_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_t.APPLICATION) Or (filePath).Contains(Self.trackedStrings_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_t.APP)) Or (filePath).Contains(Self.trackedStrings_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_t.HTML_TEMP))) Then
                If (Not ((filePath).Contains(Self.trackedStrings_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_t.TARGET_PATH_WINDOWS) Or (filePath).Contains(Self.trackedStrings_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_t.TARGET_PATH_UNIX))) Then
                    If Self.gitProcessHelper_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_t.isTracked(file) Then
                        Return JBoolean_S.jc().TRUE_
                    Else
                    End If
                Else
                End If
            Else
            End If
        End If
        Return JBoolean_S.jc().FALSE_
    End Method
End Type

Type DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_S
    Global jinst:DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_S

    Function jc:DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_S()
        If jinst = Null Then
            jinst = New DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function main(args:String[])
        Local commonFileStrings:CommonDataFileStrings = CommonDataFileStrings_S.getInstance()
        Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        list.add(commonFileStrings.JAVA)
        Local filePath:String = "G:\mnt\bc\mydev\games\ZeptoRacer\platform\j2se\ZeptoRacerStaticPathsJ2SEM\target\dependency\org\allbinary\logic\system\security\licensing\ZeptoRacerPCClientInformation.java"
        Local result:Int = New DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(list).visit(AbFile_S.createAbFileFromRawPath(filePath))
        JR.out_println((filePath + " is Tracked: ") + JR.bstr(result))
    End Function
End Type

