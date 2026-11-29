' Generated Code Do Not Modify
' package org.allbinary.business.installer
' juses LogUtil AbIOSystem StringMaker URLGLOBALS AbPath StringUtil AbFile Directory BasicArrayList FileUploadData Exception

Type DeleteCloud Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DeleteCloud()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_DeleteCloud:DeleteCloud()
        Self.jfields_DeleteCloud()
        Return Self
    End Method
    

    Method delete_:Int(prePath:String, current:Int, total:Int)
        Try
            If AbIOSystem_S.getInstance().isType("com.vobject.appengine.java.io") Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append(URLGLOBALS_S.getWebappPath())
                stringBuffer.append(prePath)
                Local path:AbPath = New AbPath.jinit_AbPath(stringBuffer.toString(), StringUtil_S.getInstance().EMPTY_STRING)
                Local file:AbFile = AbFile_S.createAbFileFromAbPath(path)
                Local fileBasicArrayList:BasicArrayList = Directory_S.getInstance().search(file, True)
                Local size:Int = fileBasicArrayList.size()
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append("Searched: ")
                stringBuffer.append(path.toFileSystemString())
                stringBuffer.append(" BasicArrayList: ")
                stringBuffer.appendint(size)
                Local portion:Int = (size / total) + 1
                Local start:Int = portion * current
                Local end_:Int = start + portion
                If end_ > size Then
                    end_ = size
                End If
                stringBuffer.append(" Section: ")
                stringBuffer.appendint(start)
                stringBuffer.append(" - ")
                stringBuffer.appendint(end_)
                Self.logUtil_t.putF(stringBuffer.toString(), Self, "initialize()")
                Local nextFile:AbFile
                If 1 Then
                    Local index:Int = start
                    #jl1
                    While index < end_
                    nextFile = AbFile(fileBasicArrayList.get(index))
                    Try
                        If JR.indexOf(nextFile.getPath(), FileUploadData_S.getInstance().FILE) < 0 Then
                            nextFile.delete_()
                        End If
                    Catch e:Exception
                    End Try
                        index :+ 1
                    Wend
                End If
                Self.logUtil_t.putF("Deleted Files From Cloud", Self, "initialize()")
            End If
            Return True
        Catch e:Exception
            Self.logUtil_t.put("Unable to copy installer files into cloud", Self, "initialize()", e)
            Return False
        End Try
        Return False
    End Method
End Type

Type DeleteCloud_S
    Global jinst:DeleteCloud_S

    Function jc:DeleteCloud_S()
        If jinst = Null Then
            jinst = New DeleteCloud_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

