' Generated Code Do Not Modify
' package org.allbinary.logic.io.file
' juses SubDirectory AbFile BasicArrayList JSystem Exception BasicArrayListD VisitorFileFilter DirectoryOrIncludeFileExtensionBooleanFileVisitor DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor DirectoryBooleanFileVisitor

Type FileListFetcher Extends JObject
    Field subDirectory_FileListFetcher_t:SubDirectory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FileListFetcher()
        Self.subDirectory_FileListFetcher_t = SubDirectory_S.getInstance()
    End Method

    Method jinit_FileListFetcher:FileListFetcher()
        Self.jfields_FileListFetcher()
        Return Self
    End Method
    

    Method getFiles:BasicArrayList(path:String)
        Try
            Local files:BasicArrayList = Self.subDirectory_FileListFetcher_t.search(AbFile_S.createAbFile(path))
            Return files
        Catch e:Exception
            e.printStackTrace()
            JR.out_println((("Error: " + JR.str(e)) + "~nMsg: ") + e.getMessage())
        End Try
        Return Null
    End Method
    

    Method getFiles:BasicArrayList(path:String, includeExtensions:String[])
        Try
            Local includeExtensionBasicArrayList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local size:Int = includeExtensions.Length
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                includeExtensionBasicArrayList.add(includeExtensions[index])
                    index :+ 1
                Wend
            End If
            Local visitorFileFilter_l:VisitorFileFilter = New VisitorFileFilter.jinit_VisitorFileFilter(New DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor(includeExtensionBasicArrayList))
            Local files:BasicArrayList = Self.subDirectory_FileListFetcher_t.search(visitorFileFilter_l, AbFile_S.createAbFile(path))
            Return files
        Catch e:Exception
            e.printStackTrace()
            JR.out_println((("Error: " + JR.str(e)) + "~nMsg: ") + e.getMessage())
        End Try
        Return Null
    End Method
    

    Method getFiles:BasicArrayList(path:String, includeExtension:String)
        Try
            Local includeExtensionBasicArrayList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            includeExtensionBasicArrayList.add(includeExtension)
            Local visitorFileFilter_l:VisitorFileFilter = New VisitorFileFilter.jinit_VisitorFileFilter(New DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor(includeExtensionBasicArrayList))
            Local files:BasicArrayList = Self.subDirectory_FileListFetcher_t.search(visitorFileFilter_l, AbFile_S.createAbFile(path))
            Return files
        Catch e:Exception
            e.printStackTrace()
            JR.out_println((("Error: " + JR.str(e)) + "~nMsg: ") + e.getMessage())
        End Try
        Return Null
    End Method
    

    Method getFiles:BasicArrayList(path:String, pathIncludes:String, includeExtension:String)
        Try
            Local includeExtensionBasicArrayList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            includeExtensionBasicArrayList.add(includeExtension)
            Local visitorFileFilter_l:VisitorFileFilter = New VisitorFileFilter.jinit_VisitorFileFilter(New DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor(includeExtensionBasicArrayList, pathIncludes))
            Local files:BasicArrayList = Self.subDirectory_FileListFetcher_t.search(visitorFileFilter_l, AbFile_S.createAbFile(path))
            Return files
        Catch e:Exception
            e.printStackTrace()
            JR.out_println((("Error: " + JR.str(e)) + "~nMsg: ") + e.getMessage())
        End Try
        Return Null
    End Method
    

    Method getTrackedFiles:BasicArrayList(path:String, includeExtensions:String[])
        Try
            Local includeExtensionBasicArrayList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local size:Int = includeExtensions.Length
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < size
                includeExtensionBasicArrayList.add(includeExtensions[index])
                    index :+ 1
                Wend
            End If
            Local visitorFileFilter_l:VisitorFileFilter = New VisitorFileFilter.jinit_VisitorFileFilter(New DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(includeExtensionBasicArrayList))
            Local files:BasicArrayList = Self.subDirectory_FileListFetcher_t.search(visitorFileFilter_l, AbFile_S.createAbFile(path))
            Return files
        Catch e:Exception
            e.printStackTrace()
            JR.out_println((("Error: " + JR.str(e)) + "~nMsg: ") + e.getMessage())
        End Try
        Return Null
    End Method
    

    Method getTrackedFiles:BasicArrayList(path:String, includeExtension:String)
        Try
            Local includeExtensionBasicArrayList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            includeExtensionBasicArrayList.add(includeExtension)
            Local visitorFileFilter_l:VisitorFileFilter = New VisitorFileFilter.jinit_VisitorFileFilter(New DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(includeExtensionBasicArrayList))
            Local files:BasicArrayList = Self.subDirectory_FileListFetcher_t.search(visitorFileFilter_l, AbFile_S.createAbFile(path))
            Return files
        Catch e:Exception
            e.printStackTrace()
            JR.out_println((("Error: " + JR.str(e)) + "~nMsg: ") + e.getMessage())
        End Try
        Return Null
    End Method
    

    Method getDirectories:BasicArrayList(path:String)
        Try
            Local visitorFileFilter_l:VisitorFileFilter = New VisitorFileFilter.jinit_VisitorFileFilter(New DirectoryBooleanFileVisitor.jinit_DirectoryBooleanFileVisitor())
            Local files:BasicArrayList = Self.subDirectory_FileListFetcher_t.search(visitorFileFilter_l, AbFile_S.createAbFile(path))
            Return files
        Catch e:Exception
            e.printStackTrace()
            JR.out_println((("Error: " + JR.str(e)) + "~nMsg: ") + e.getMessage())
        End Try
        Return Null
    End Method
End Type

Type FileListFetcher_S
    Global jinst:FileListFetcher_S
    Field instance:FileListFetcher

    Function jc:FileListFetcher_S()
        If jinst = Null Then
            jinst = New FileListFetcher_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FileListFetcher.jinit_FileListFetcher()
    End Method
    

    Function getInstance:FileListFetcher()
        Return FileListFetcher_S.jc().instance
    End Function
End Type

