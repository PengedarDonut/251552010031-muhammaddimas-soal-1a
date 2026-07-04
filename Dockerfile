FROM nginx:alpine

# ── Build-time arguments (diisi lewat docker-compose.yml -> build.args) ──
ARG NAMA="Muhammad Dimas"
ARG NIM="251552010031"
ARG PRODI="Teknik Informatika"
ARG KAMPUS="STMIK Tazkia"
ARG MINAT="Cloud Computing dan DevOps"
ARG ALASAN="Teknologi adalah kunci perubahan dunia. Saya ingin menjadi bagian dari inovasi yang memberikan dampak nyata bagi masyarakat."
ARG CITA="Menjadi profesional teknologi yang handal dan terus berkembang mengikuti kebutuhan industri digital masa depan."

# Salin file HTML & CSS asli (tidak diubah manual)
COPY html/ /usr/share/nginx/html/

# Ganti semua placeholder secara otomatis saat proses build image
RUN sed -i \
    -e "s#NAMA_PLACEHOLDER#${NAMA}#g" \
    -e "s#NIM_PLACEHOLDER#${NIM}#g" \
    -e "s#PRODI_PLACEHOLDER#${PRODI}#g" \
    -e "s#KAMPUS_PLACEHOLDER#${KAMPUS}#g" \
    -e "s#MINAT_PLACEHOLDER#${MINAT}#g" \
    -e "s#ALASAN_PLACEHOLDER#${ALASAN}#g" \
    -e "s#CITA_PLACEHOLDER#${CITA}#g" \
    /usr/share/nginx/html/index.html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
