
if [[ $1 == "-p" ]]; then
  deployPath=/data/wxpusher/wxpusher-docs-fe/docs/
  server=124.222.196.7
  port=22
  echo "腾讯main-new服务器"
else
  deployPath=/data/app/wxpusher-test/wxpusher-docs/docs/
  server=115.28.141.240
  port=22
  echo "部署测试环境"
fi


targetFile=dist.tar.gz

echo "打包产物"

tar --no-xattrs --no-mac-metadata -zcf  ${targetFile} -C docs .    

echo "上传"

ssh -p ${port} admin@${server} "
if [ ! -d ${deployPath} ]; then
    echo  "文件夹不存在，创建文件夹"
    mkdir -p ${deployPath}
fi
"
echo "上传文件:${targetFile}"
if ! scp -P ${port} ${targetFile} admin@${server}:${deployPath}${targetFile}; then
    rm -f -- "${targetFile}"
    echo "上传失败" >&2
    exit 1
fi
echo "上传完成"

echo "解压"
ssh -p ${port} admin@${server} "
tar -zxf ${deployPath}${targetFile} -C ${deployPath} &&
rm -f -- '${deployPath}message-detail-upgrade.html' &&
rm ${deployPath}${targetFile}
"
deployStatus=$?
rm ${targetFile}
if [[ ${deployStatus} == 0 ]]; then
    echo "\033[32m 部署完成"
else
    echo "\033[31m 部署失败"
    exit "${deployStatus}"
fi
