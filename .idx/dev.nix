nix
{ pkgs, ... }: {
  # Sử dụng channel stable mới nhất
  channel = "stable-23.11";

  # 1. Cấu hình các gói phần mềm (Packages)
  packages = [
    pkgs.nodejs_20
    pkgs.nodePackages.firebase-tools # Firebase CLI
    pkgs.nodePackages.typescript-language-server
    pkgs.yarn # Hoặc giữ nguyên npm nếu bạn thích
  ];

  # 2. Cấu hình biến môi trường (Env)
  env = {
    # Ví dụ: Nếu bạn cần dùng Gemini API hoặc các cấu hình khác
    # GEMINI_API_KEY = "AIzaSyD..."; 
  };

  # 3. Các tiện ích mở rộng hữu ích cho React Native/Firebase (Extensions)
  idx.extensions = [
    "dsznajder.es7-react-js-snippets" # Snippets cho React
    "dbaeumer.vscode-eslint"          # Kiểm lỗi code
    "esbenp.prettier-vscode"          # Định dạng code chuyên nghiệp
    "ms-vscode.vscode-typescript-next" # Hỗ trợ TS tốt hơn
  ];

  # 4. Cấu hình quy trình làm việc tự động (Workspace Hooks)
  idx.workspace = {
    # Chạy khi workspace được tạo lần đầu
    onCreate = {
      npm-install = "npm install";
    };
    # Chạy mỗi khi workspace được khởi động lại
    onStart = {
      # Tự động build web mỗi khi mở workspace (tùy chọn)
      # web-build = "npx expo export --platform web";
    };
  };

  # 5. Cấu hình Preview để xem trước ứng dụng ngay trong IDE
  idx.previews = {
    enable = true;
    previews = {
      web = {
        command = [
          "npx"
          "expo"
          "start"
          "--web"
          "--port"
          "$PORT"
          "--host"
          "0.0.0.0"
        ];
        manager = "web";
      };
    };
  };
}
