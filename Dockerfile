FROM node:current-alpine3.22 as base 
WORKDIR /app
COPY package.json ./

FROM base as dev
RUN npm install 
COPY . .
EXPOSE 3000
ENV PORT = 3000
CMD ["npm", "run", "dev"] 

FROM base as prod
RUN npm install --only=production
COPY . .
EXPOSE 3000
ENV PORT = 3000
CMD ["npm", "start"]
